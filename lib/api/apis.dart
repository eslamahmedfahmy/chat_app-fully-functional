import 'dart:developer';
import 'dart:io';
import 'package:chat_app_fully_functional/models/message.dart';
import 'package:chat_app_fully_functional/models/models.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_storage/firebase_storage.dart';

class Apis {
  static FirebaseAuth auth = FirebaseAuth.instance;
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static FirebaseStorage storage = FirebaseStorage.instance;

  static User get user => auth.currentUser!;
  static void showProgressIndicator(BuildContext context) {
    showDialog<void>(
        context: context,
        builder: (_) => Center(
          child: CircularProgressIndicator(),
        ));
  }

  static FirebaseMessaging fMessaging = FirebaseMessaging.instance;

  static Future<void> getFirebaseMessagingToken() async {
    await fMessaging.requestPermission();
    // getToken() is deprecated in favour of register()/onRegistered, but that
    // pair reports the Firebase Installation ID, not the FCM token this app
    // stores and sends pushes to. Keep the token call until the backend moves.
    // ignore: deprecated_member_use
    await fMessaging.getToken().then((t) {
      if (t != null) {
        me.pushToken = t;
      }
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('Got a message whilst in the foreground!');
      log('Message data: ${message.data}');

      if (message.notification != null) {
        log('Message also contained a notification: ${message.notification}');
      }
    });
  }

  static Future<bool> userExists() async {
    return (await firestore
        .collection("users")
        .doc(auth.currentUser!.uid)
        .get())
        .exists;
  }

  static Future<bool> addChatUser(String email) async {
    final data = await firestore
        .collection("users")
        .where('email', isEqualTo: email)
        .get();
    if (data.docs.isNotEmpty && data.docs.first.id != auth.currentUser!.uid) {
      firestore
          .collection('users')
          .doc(auth.currentUser!.uid)
          .collection('my_users')
          .doc(data.docs.first.id)
          .set({});
      return true;
    } else {
      return false;
    }
  }

  static Future<void> createNewUser({
    required String id,
    required String name,
    required String email,
  }) async {
    final time = DateTime.now().microsecondsSinceEpoch.toString();
    final chatUser = ChatUser(
        id: id,
        about: "Let,s Start Chit Chat",
        email: email,
        name: name,
        createdAt: time,
        image: user.photoURL ??
            "https://cdn-icons-png.flaticon.com/512/149/149071.png",
        isOnline: false,
        lastActive: time,
        pushToken: "");
    return await firestore
        .collection("users")
        .doc(user.uid)
        .set(chatUser.toJson());
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllUsers(
      List<String> userId) {
    return firestore
        .collection('users')
        .where('id',
        whereIn: userId.isEmpty
            ? ['']
            : userId) //because empty list throws an error
        .snapshots();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getMyUsers() {
    return firestore
        .collection("users")
        .doc(auth.currentUser!.uid)
        .collection('my_users')
        .snapshots();
  }

  static Future<void> sendFirstMessage(
      ChatUser chatUser, String msg, Type type) async {
    await firestore
        .collection('users')
        .doc(chatUser.id)
        .collection('my_users')
        .doc(user.uid)
        .set({}).then((value) => sendMessage(chatUser, msg, type));
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getUserInfo(
      ChatUser chatUser) {
    return firestore
        .collection("users")
        .where(
      "id",
      isEqualTo: chatUser.id,
    )
        .snapshots();
  }

  static Future<void> updateActiveStatus(bool isOnline) async {
    firestore.collection('users').doc(user.uid).update({
      'is_online': isOnline,
      'last_active': DateTime.now().millisecondsSinceEpoch.toString(),
      'push_token': me.pushToken,
    });
  }

  static late ChatUser me;
  static Future<void> currentUserInfo() async {
    await firestore.collection("users").doc(user.uid).get().then((value) async {
      if (value.exists) {
        me = ChatUser.fromJson(value.data()!);
        getFirebaseMessagingToken();
        updateActiveStatus(true);
        log('My Data: ${value.data()}');
      } else {
        await createNewUser(
            email: me.email.toString(),
            name: me.name.toString(),
            id: user.uid)
            .then((value) => currentUserInfo());
      }
    });
  }


  static Future<void> updateUserProfile() async {
    await firestore.collection("users").doc(user.uid).update({
      "name": me.name,
      "about": me.about,
    });
  }

  static Future<void> updateUserProfileImage(File file) async {
    final ext = file.path.split(".").last;
    final ref = storage.ref().child("profileImage/${user.uid}.$ext");
    await ref.putFile(file).then((p0) {
      log("Data transfered");
    });
    me.image = await ref.getDownloadURL();

    await firestore.collection("users").doc(user.uid).update({
      "image": me.image,
    });
  }


  static String getConversationId(String id) => user.uid.hashCode <= id.hashCode
      ? '${user.uid}_$id'
      : '${id}_${user.uid}';

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllChats(
      ChatUser user) {
    return firestore
        .collection("chats/${getConversationId(user.id.toString())}/messages/")
        .orderBy("sent", descending: true)
        .snapshots();
  }

  static Future<void> sendMessage(
      ChatUser chatUser, String msg, Type type) async {
    final time = DateTime.now().millisecondsSinceEpoch.toString();
    final Message message = Message(
        formId: user.uid,
        msg: msg,
        read: "",
        sent: time,
        toId: chatUser.id,
        type: type);
    final ref = firestore.collection(
        "chats/${getConversationId(chatUser.id.toString())}/messages/");
    await ref.doc(time).set(message.toJson()).then((value) {
    });
  }

  static Future<void> updateMessageReadStatus(Message message) async {
    firestore
        .collection(
        "chats/${getConversationId(message.formId.toString())}/messages/")
        .doc(message.sent)
        .update({"read": DateTime.now().millisecondsSinceEpoch.toString()});
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getLastMsg(ChatUser user) {
    return firestore
        .collection("chats/${getConversationId(user.id.toString())}/messages/")
        .orderBy("sent", descending: true)
        .limit(1)
        .snapshots();
  }

  static Future<void> sendChatImage(ChatUser chatUser, File file) async {
    final ext = file.path.split(".").last;
    final ref = storage.ref().child(
        "Images/${getConversationId(chatUser.id.toString())}${DateTime.now().millisecondsSinceEpoch}}.$ext");
    await ref.putFile(file).then((p0) {
      log("Data transfered");
    });
    final imageUrl = await ref.getDownloadURL();

    await sendMessage(chatUser, imageUrl, Type.image);
  }

  static Future<void> deleteMessage(Message message) async {
    await firestore
        .collection(
        'chats/${getConversationId(message.toId.toString())}/messages/')
        .doc(message.sent)
        .delete();

    if (message.type == Type.image) {
      await storage.refFromURL(message.msg.toString()).delete();
    }
  }
}
