import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCSNzGcp5O0MsrlQCOKDcyBYBP0UGhXKjU',
    authDomain: 'gym101-456b6.firebaseapp.com',
    projectId: 'gym101-456b6',
    storageBucket: 'gym101-456b6.firebasestorage.app',
    messagingSenderId: '985814660490',
    appId: '1:985814660490:web:e6c33231a0b2bdd1fd4473',
    measurementId: 'G-0J9D8237CL',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: 'YOUR_ANDROID_APP_ID',
    messagingSenderId: '985814660490',
    projectId: 'gym101-456b6',
    storageBucket: 'gym101-456b6.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: 'YOUR_IOS_APP_ID',
    messagingSenderId: '985814660490',
    projectId: 'gym101-456b6',
    storageBucket: 'gym101-456b6.firebasestorage.app',
    iosBundleId: 'com.gym101.gym101',
  );
}
