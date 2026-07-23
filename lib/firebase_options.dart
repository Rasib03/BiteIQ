

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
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
    apiKey: 'AIzaSyDBf8EP8GXJzoqQSjMMyRPgPEeBEQ6BAwU',
    appId: '1:357071937606:android:c6625250853b9b318a2a47',
    messagingSenderId: '357071937606',
    projectId: 'biteiq-ab50d',
    storageBucket: 'biteiq-ab50d.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAu31pm_YxvVEb6XG8kBzyS1wwv9KWIPI4',
    appId: '1:357071937606:ios:fe53a40bbbc275058a2a47',
    messagingSenderId: '357071937606',
    projectId: 'biteiq-ab50d',
    storageBucket: 'biteiq-ab50d.firebasestorage.app',
    androidClientId: '357071937606-k448eknbki1s6ea12hnf9mfpcdbtsk9n.apps.googleusercontent.com',
    iosClientId: '357071937606-gmt8kl52p48ekuevnqotr37pqrgh6qrb.apps.googleusercontent.com',
    iosBundleId: 'com.example.biteIq',
  );
}
