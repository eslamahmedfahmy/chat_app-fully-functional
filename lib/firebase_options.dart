// Firebase configuration for this app.
//
// The web entry is the "chat-app-web" app registered in the same Firebase
// project the Android build already uses (chat-app-fully-functional, see
// android/app/google-services.json). It exists so the web build can boot, and
// so the README screenshots can be taken from a real running build.
//
// The mobile platforms keep using their own config files
// (android/app/google-services.json, ios/Runner/GoogleService-Info.plist), so
// main.dart only passes these options on web.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static FirebaseOptions get web => const FirebaseOptions(
        apiKey: 'AIzaSyDm6xlS981s4JkAFZOBayZj2REdmRJS2ao',
        appId: '1:87944076872:web:d348e3b39f97c8a167827d',
        messagingSenderId: '87944076872',
        projectId: 'chat-app-fully-functional',
        authDomain: 'chat-app-fully-functional.firebaseapp.com',
        storageBucket: 'chat-app-fully-functional.firebasestorage.app',
      );
}
