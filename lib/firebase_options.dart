import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

/// Web config for the chat-app-fully-functional Firebase project.
/// These values are client identifiers, not secrets. Access is controlled by
/// Firestore rules and API key restrictions in the Firebase/Google Cloud console.
class DefaultFirebaseOptions {
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDm6xlS981s4JkAFZOBayZj2REdmRJS2ao',
    authDomain: 'chat-app-fully-functional.firebaseapp.com',
    projectId: 'chat-app-fully-functional',
    storageBucket: 'chat-app-fully-functional.firebasestorage.app',
    messagingSenderId: '87944076872',
    appId: '1:87944076872:web:d348e3b39f97c8a167827d',
  );
}
