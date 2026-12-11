const assert = require('node:assert/strict');
const project = 'demo-wonderspace-verification';
const auth = 'http://127.0.0.1:19099/identitytoolkit.googleapis.com/v1/accounts';
const api = 'http://127.0.0.1:18080/v1/projects/' + project + '/databases/(default)/documents';
const ref = (path) => 'projects/' + project + '/databases/(default)/documents/' + path;

async function request(url, method = 'GET', token, body) {
  const response = await fetch(url, {
    method,
    headers: {
      ...(token ? {Authorization: 'Bearer ' + token} : {}),
      ...(body ? {'Content-Type': 'application/json'} : {}),
    },
    body: body ? JSON.stringify(body) : undefined,
  });
  return {status: response.status, data: await response.json()};
}

async function expect(label, status, action) {
  const result = await action;
  assert.equal(result.status, status, label + ': ' + JSON.stringify(result.data));
  console.log('PASS ' + label);
  return result.data;
}

function fields(values) {
  return Object.fromEntries(Object.entries(values).map(([key, value]) => [
    key, value === null ? {nullValue: null} : Number.isInteger(value)
      ? {integerValue: String(value)} : {stringValue: value},
  ]));
}

const commit = (path, values, timestamp, token, createOnly = false) => request(
  api + ':commit', 'POST', token, {
    writes: [{
      update: {name: ref(path), fields: fields(values)},
      updateTransforms: [{fieldPath: timestamp, setToServerValue: 'REQUEST_TIME'}],
      ...(createOnly ? {currentDocument: {exists: false}} : {}),
    }],
  },
);
const get = (path, token) => request(api + '/' + path, 'GET', token);

async function account(name) {
  return expect('create local ' + name + ' account', 200, request(
    auth + ':signUp?key=demo-only', 'POST', null, {
      email: name + '-' + Date.now() + '@wonderspace.test',
      password: 'WonderSpace-local-test-42',
      returnSecureToken: true,
    },
  ));
}

async function run() {
  const manager = await account('manager');
  const reader = await account('reader');
  const m = manager.idToken;
  const r = reader.idToken;
  const own = 'users/' + manager.localId + '/onboarding/v1';
  const other = 'users/' + reader.localId + '/onboarding/v1';
  const role = 'activityAdmins/' + manager.localId;

  await expect('new account has no onboarding result', 404, get(own, m));
  await expect('cannot read another account’s onboarding', 403, get(own, r));
  await expect('cannot write another account’s onboarding', 403,
    commit(own, {outcome: 'skipped'}, 'finishedAt', r, true));
  await expect('invalid outcome is rejected', 403,
    commit(own, {outcome: 'invalid'}, 'finishedAt', m, true));
  await expect('finish onboarding', 200,
    commit(own, {outcome: 'completed'}, 'finishedAt', m, true));
  await expect('skip onboarding independently', 200,
    commit(other, {outcome: 'skipped'}, 'finishedAt', r, true));
  for (const [path, token, outcome] of [[own, m, 'completed'], [other, r, 'skipped']]) {
    const saved = await expect('read saved ' + outcome + ' result', 200, get(path, token));
    assert.equal(saved.fields.outcome.stringValue, outcome);
    assert.ok(saved.fields.finishedAt.timestampValue);
  }

  await expect('reader cannot grant an activity admin role', 403,
    request(api + '/' + role, 'PATCH', r, {fields: fields({role: 'activity-manager'})}));
  await expect('seed manager role in the local emulator', 200,
    request(api + '/' + role, 'PATCH', 'owner', {fields: fields({role: 'activity-manager'})}));
  const id = 'activities/verify-' + manager.localId;
  const activity = {
    title: 'Paper boat', library: 'play', setting: 'indoor',
    minAge: 5, maxAge: 8, minutes: 15, minPlayers: 1, maxPlayers: 3,
    materials: 'Paper', instructions: 'Fold the paper.', story: null, relatedId: null,
    status: 'draft', revision: 1,
  };
  const write = (token, next, create = false) =>
    commit(id, next, 'updatedAt', token, create);
  await expect('reader cannot create a draft', 403, write(r, activity, true));
  await expect('manager creates a draft', 200, write(m, activity, true));
  await expect('manager can read the draft', 200, get(id, m));
  await expect('reader cannot see the draft', 403, get(id, r));
  const published = {...activity, status: 'published', revision: 2};
  await expect('manager publishes', 200, write(m, published));
  await expect('reader sees published activity', 200, get(id, r));
  const query = (token, where) => request(api + ':runQuery', 'POST', token, {
    structuredQuery: {from: [{collectionId: 'activities'}], ...(where ? {where} : {})},
  });
  const visible = await expect('reader can query published activities', 200, query(r, {
    fieldFilter: {field: {fieldPath: 'status'}, op: 'EQUAL', value: {stringValue: 'published'}},
  }));
  assert.ok(visible.some((row) => row.document?.name === ref(id)));
  await expect('reader cannot query the unrestricted catalogue', 403, query(r));
  const edited = {...published, title: 'Paper boat race', revision: 3};
  await expect('reader cannot edit a published activity', 403, write(r, edited));
  await expect('manager edits the published activity', 200, write(m, edited));
  await expect('stale edit cannot overwrite a newer revision', 403, write(m, edited));
  await expect('manager archives', 200, write(m, {...edited, status: 'archived', revision: 4}));
  await expect('reader cannot see the archived activity', 403, get(id, r));
  await expect('manager restores as draft', 200, write(m, {...edited, status: 'draft', revision: 5}));
  const restored = await expect('restored activity reads back as a draft', 200, get(id, m));
  assert.equal(restored.fields.status.stringValue, 'draft');
}

run().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
