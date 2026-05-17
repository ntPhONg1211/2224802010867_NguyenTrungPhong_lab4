// File generated based on Firebase project: contacts-app-73af8
// Project: contacts-app | Package: com.example.contacts_app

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
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBDi0P7ezytMk-vtROy98tefng51BjgAWk',
    appId: '1:742429458450:android:c7fdc4bcd7cddcca3e98cb',
    messagingSenderId: '742429458450',
    projectId: 'contacts-app-73af8',
    storageBucket: 'contacts-app-73af8.appspot.com',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCFL48JawJpFgJgnS1Sn7Sf-ZmAHsMIeLU',
    appId: '1:742429458450:web:contacts_app_web',
    messagingSenderId: '742429458450',
    projectId: 'contacts-app-73af8',
    authDomain: 'contacts-app-73af8.firebaseapp.com',
    storageBucket: 'contacts-app-73af8.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBDi0P7ezytMk-vtROy98tefng51BjgAWk',
    appId: '1:742429458450:ios:contacts_app_ios',
    messagingSenderId: '742429458450',
    projectId: 'contacts-app-73af8',
    storageBucket: 'contacts-app-73af8.appspot.com',
    iosBundleId: 'com.example.contactsApp',
  );
}
