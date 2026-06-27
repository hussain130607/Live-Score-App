import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web. '
        'Run: flutterfire configure',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform. '
          'Run: flutterfire configure',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAWEaJXHpMziSjm7ztNJ5rEV2KURDhk1bg',
    appId: '1:1076662374165:android:4e364d5d62dbd72b23a31c',
    messagingSenderId: '1076662374165',
    projectId: 'live-score-app-7f0c6',
    storageBucket: 'live-score-app-7f0c6.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDeV4n-sal3HYxqRIU7unR1jjVNjyw2qi0',
    appId: '1:1076662374165:ios:9246901b02640ae423a31c',
    messagingSenderId: '1076662374165',
    projectId: 'live-score-app-7f0c6',
    storageBucket: 'live-score-app-7f0c6.appspot.com',
    iosBundleId: 'com.ostad.firebaseLiveScoreApp',
  );
}
