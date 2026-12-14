# Chat App

A one-to-one chat app built with Flutter and Firebase. Users sign up with email, add a contact by email, and exchange messages in real time through Cloud Firestore.

[![CI](https://github.com/eslamahmedfahmy/chat_app-fully-functional/actions/workflows/flutter.yml/badge.svg)](https://github.com/eslamahmedfahmy/chat_app-fully-functional/actions/workflows/flutter.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

<p>
  <img src="docs/screenshots/sign_up.png" width="190" alt="Sign up">
  <img src="docs/screenshots/login.png" width="190" alt="Login">
  <img src="docs/screenshots/chats.png" width="190" alt="Chat list">
  <img src="docs/screenshots/conversation.png" width="190" alt="Conversation">
</p>

_Screenshots are from the web build running against a real Firebase project._

## Features

- Email sign-up and login (Firebase Auth)
- Add a contact by their email address
- Real-time one-to-one messages (Cloud Firestore)
- Image messages and profile pictures (Firebase Storage, needs Storage enabled)
- Emoji picker, save image to gallery
- Push notifications through FCM, sent by a Cloud Function (see `functions/`)
- Google Sign-In code is included but needs the Google provider enabled in Firebase

## Tech stack

| Area | Technology |
| --- | --- |
| Framework | Flutter, Dart (SDK >= 3.4) |
| Auth | firebase_auth, google_sign_in |
| Database | cloud_firestore |
| Storage | firebase_storage |
| Notifications | firebase_messaging + Cloud Function |
| Other | image_picker, emoji_picker_flutter, cached_network_image, saver_gallery, intl (date formatting), fluttertoast (copy/save toasts), shared_preferences (remembers the last login email, never the password), cupertino_icons |

## Project structure

```
lib/
├── api/              # Firebase access (Apis)
├── features/pages/   # auth, home, chat, profile screens
├── models/
├── utils/
└── widgets/
functions/            # Cloud Function that sends push notifications
```

Firestore layout: `users/{uid}`, `users/{uid}/my_users/{contactUid}`, `chats/{conversationId}/messages/{messageId}`.

## Getting started

1. Create a Firebase project. Enable Authentication (Email/Password) and Cloud Firestore.
2. Add your Android/iOS app and put your own `google-services.json` / `GoogleService-Info.plist` in place (use `flutterfire configure` for web).
3. Firestore rules: allow reads and writes only for signed-in users, for example `allow read, write: if request.auth != null;`. Tighten per collection before going public.
4. Run:

```bash
git clone https://github.com/eslamahmedfahmy/chat_app-fully-functional.git
cd chat_app-fully-functional
flutter pub get
flutter run
```

## Push notifications

The app no longer holds a server key. Deploy the function in `functions/` (`firebase deploy --only functions`, needs the Blaze plan) so a new message triggers an FCM push using the receiver's saved token.

## Tests

```bash
flutter test
flutter analyze
```

15 unit and widget tests cover the message and user models (JSON round trip, defaults for missing fields), the date helpers, the remembered login email and the toast helper. The Firebase screens are not covered by automated tests because they need a live Firebase project.

## Status

Verified:
- `flutter analyze` reports no issues and `flutter test` passes (15 tests).
- CI (`.github/workflows/flutter.yml`) runs analyze, test and a debug APK build, plus a syntax check of the Cloud Function.
- The Android build pins the NDK to 27.3.13750724, the version the GitHub Actions runner image ships, so CI never downloads an NDK.
- Earlier manual run of the web build against a real Firebase project: sign-up, add contact, and sending and reading a message worked in Firestore.

Not verified: iOS and desktop builds, push delivery, Google Sign-In, image upload, and a run on a physical Android device. The Android build is only checked by CI.

## Author

**Eslam Fahmy** · [LinkedIn](https://www.linkedin.com/in/eslam-ahmed-fahmy-340220202)

## License

[MIT](LICENSE)
