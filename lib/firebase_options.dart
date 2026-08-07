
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
        return macos;
      case TargetPlatform.windows:
        return windows;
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

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAuToVCUBwsZXn2es5p8DuaACW89FoGJf0',
    appId: '1:890072701848:web:bca7a4b5386df2e360e9ed',
    messagingSenderId: '890072701848',
    projectId: 'bakeandcake-82bb8',
    authDomain: 'bakeandcake-82bb8.firebaseapp.com',
    storageBucket: 'bakeandcake-82bb8.firebasestorage.app',
    measurementId: 'G-X1FD628L6E',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCCDf9ARYLFd2MB0IL4XCHcR-HCBTzO1hw',
    appId: '1:890072701848:android:f1d5425b57dcad2e60e9ed',
    messagingSenderId: '890072701848',
    projectId: 'bakeandcake-82bb8',
    storageBucket: 'bakeandcake-82bb8.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCuSNW18RAiQhvKnlP3IeU6bC3Aaa-OSgU',
    appId: '1:890072701848:ios:51467698936ff1ab60e9ed',
    messagingSenderId: '890072701848',
    projectId: 'bakeandcake-82bb8',
    storageBucket: 'bakeandcake-82bb8.firebasestorage.app',
    iosBundleId: 'com.example.bakeandcake',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCuSNW18RAiQhvKnlP3IeU6bC3Aaa-OSgU',
    appId: '1:890072701848:ios:51467698936ff1ab60e9ed',
    messagingSenderId: '890072701848',
    projectId: 'bakeandcake-82bb8',
    storageBucket: 'bakeandcake-82bb8.firebasestorage.app',
    iosBundleId: 'com.example.bakeandcake',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAuToVCUBwsZXn2es5p8DuaACW89FoGJf0',
    appId: '1:890072701848:web:baf0d76910653b1e60e9ed',
    messagingSenderId: '890072701848',
    projectId: 'bakeandcake-82bb8',
    authDomain: 'bakeandcake-82bb8.firebaseapp.com',
    storageBucket: 'bakeandcake-82bb8.firebasestorage.app',
    measurementId: 'G-94CMRD37NY',
  );
}
