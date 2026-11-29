import 'package:chat_app_fully_functional/models/message.dart';
import 'package:chat_app_fully_functional/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Message', () {
    test('round-trips through json', () {
      final m = Message(
        toId: 'b',
        formId: 'a',
        msg: 'hello',
        read: '',
        sent: '1700000000000',
        type: Type.text,
      );
      final back = Message.fromJson(m.toJson());
      expect(back.toId, 'b');
      expect(back.formId, 'a');
      expect(back.msg, 'hello');
      expect(back.sent, '1700000000000');
      expect(back.type, Type.text);
    });

    test('image type is preserved', () {
      final m = Message(msg: 'url', type: Type.image);
      expect(Message.fromJson(m.toJson()).type, Type.image);
    });

    test('unknown type falls back to text', () {
      final m = Message.fromJson({
        'toId': 'b',
        'formId': 'a',
        'msg': 'x',
        'read': '',
        'sent': '1',
        'type': 'sticker',
      });
      expect(m.type, Type.text);
    });
  });

  group('ChatUser', () {
    test('round-trips through json', () {
      final u = ChatUser(
        id: 'u1',
        name: 'Sara',
        email: 's@example.com',
        about: 'hi',
        image: 'img',
        createdAt: '1',
        lastActive: '2',
        isOnline: true,
        pushToken: 't',
      );
      final back = ChatUser.fromJson(u.toJson());
      expect(back.id, 'u1');
      expect(back.name, 'Sara');
      expect(back.email, 's@example.com');
      expect(back.isOnline, true);
      expect(back.pushToken, 't');
    });

    test('missing fields become empty strings', () {
      final u = ChatUser.fromJson({'is_online': false});
      expect(u.name, '');
      expect(u.email, '');
      expect(u.id, '');
      expect(u.isOnline, false);
    });
  });
}
