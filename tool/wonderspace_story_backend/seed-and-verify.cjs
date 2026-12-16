const assert = require('node:assert/strict');
const seed = [...require('./sample-stories.json'), ...require('./additional-stories.json')];
const project = 'demo-wonderspace-stories';
const firestore = 'http://127.0.0.1:18102/v1/projects/' + project + '/databases/(default)/documents';
const auth = 'http://127.0.0.1:19102/identitytoolkit.googleapis.com/v1/accounts';

async function request(path, {method = 'GET', token, body} = {}) {
  const response = await fetch(path, {
    method,
    headers: {
      ...(token && {Authorization: 'Bearer ' + token}),
      ...(body && {'Content-Type': 'application/json'}),
    },
    body: body && JSON.stringify(body),
  });
  return {status: response.status, data: await response.json()};
}

async function expect(label, status, result) {
  const response = await result;
  assert.equal(response.status, status, label + ': ' + JSON.stringify(response.data));
  console.log('PASS ' + label);
  return response.data;
}

function fields(story) {
  const {id, ...content} = story;
  return Object.fromEntries(Object.entries(content).map(([key, value]) => [
    key, Array.isArray(value)
      ? {arrayValue: {values: value.map((line) => ({stringValue: line}))}}
      : Number.isInteger(value) ? {integerValue: String(value)} : {stringValue: value},
  ]));
}

async function run() {
  const account = await expect('local Firebase sign-in', 200, request(auth + ':signUp?key=demo-stories', {
    method: 'POST', body: {returnSecureToken: true},
  }));
  const token = account.idToken;
  const draft = {...seed[0], id: 'private-draft', status: 'draft'};
  for (const story of [...seed, draft]) {
    const result = await request(firestore + '/stories/' + story.id, {
      method: 'PATCH', token: 'owner', body: {fields: fields(story)},
    });
    assert.equal(result.status, 200, JSON.stringify(result.data));
  }
  console.log('PASS seeded 18 published stories and one draft in the emulator');

  const list = (identity, published) => request(firestore + ':runQuery', {
    method: 'POST', token: identity,
    body: {structuredQuery: {
      from: [{collectionId: 'stories'}],
      ...(published && {where: {fieldFilter: {
        field: {fieldPath: 'status'}, op: 'EQUAL', value: {stringValue: 'published'},
      }}}),
    }},
  });

  const result = await expect('signed-in user can list published stories', 200, list(token, true));
  const found = result.filter((entry) => entry.document).map((entry) => entry.document);
  assert.equal(found.length, 18);
  assert.ok(found.every((story) => !story.name.endsWith('/private-draft')));
  console.log('PASS the published list excludes the draft');
  for (const category of ['animals', 'nature', 'imagination']) {
    assert.equal(found.filter((story) => story.fields.category.stringValue === category).length, 6);
    console.log('PASS ' + category + ' has six stories');
  }
  const read = await expect('signed-in user can open a published story', 200,
    request(firestore + '/stories/' + seed[0].id, {token}));
  assert.equal(read.fields.paragraphs.arrayValue.values.length, 3);
  console.log('PASS the story reader receives the full text');
  await expect('signed-in user cannot open a draft', 403, request(firestore + '/stories/private-draft', {token}));
  await expect('unfiltered catalogue query is rejected', 403, list(token, false));
  await expect('signed-out catalogue query is rejected', 403, list(undefined, true));
  await expect('signed-in readers cannot change a story', 403,
    request(firestore + '/stories/' + seed[0].id, {
      method: 'PATCH', token, body: {fields: fields({...seed[0], title: 'Changed'})},
    }));
}

run().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
