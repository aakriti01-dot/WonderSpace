import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future<FirebaseApp> initializeWonderSpaceFirebase(
  FirebaseOptions options, {
  String? androidFallbackName,
}) async {
  if (options.projectId != 'wonderspace-fd722') {
    throw StateError('Expected the WonderSpace Firebase project.');
  }
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    FirebaseApp native;
    try {
      native = await Firebase.initializeApp();
    } on FirebaseException catch (error) {
      if (error.code != 'no-app' && error.code != 'not-initialized') rethrow;
      return Firebase.initializeApp(options: options);
    }
    if (native.options.projectId == options.projectId) return native;
    if (androidFallbackName != null) {
      return Firebase.initializeApp(name: androidFallbackName, options: options);
    }
    throw StateError('Android Firebase is configured for a different project.');
  }
  return Firebase.initializeApp(options: options);
}
