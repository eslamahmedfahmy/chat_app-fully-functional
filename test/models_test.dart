import 'package:chat_app_fully_functional/models/message.dart';
import 'package:chat_app_fully_functional/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Message', () {
    test('round-trips through JSON', () {
      final message = Message(
        toId: 'b',
        formId: 'a',
        msg: 'hello',
        read: '',
        sent: '1700000000000',
        type: Type.text,
      );
      final copy = Message.fromJson(message.toJson());
      expect(copy.toId, 'b');
      expect(copy.formId, 'a');
      expect(copy.msg, 'hello');
      expect(copy.sent, '1700000000000');
      expect(copy.type, Type.text);
    });

    test('reads the image type and treats anything else as text', () {
      Message parse(String type) => Message.fromJson({
            'toId': 'b',
            'formId': 'a',
            'msg': 'x',
            'read': '',
            'sent': '1',
            'type': type,
          });
      expect(parse('image').type, Type.image);
      expect(parse('text').type, Type.text);
      expect(parse('other').type, Type.text);
    });
  });

  group('ChatUser', () {
    test('round-trips through JSON', () {
      final user = ChatUser(
        id: 'u1',
        name: 'Sara',
        email: 'sara@example.com',
        about: 'Hi',
        isOnline: true,
      );
      final copy = ChatUser.fromJson(user.toJson());
      expect(copy.id, 'u1');
      expect(copy.name, 'Sara');
      expect(copy.email, 'sara@example.com');
      expect(copy.isOnline, isTrue);
    });

    test('missing fields fall back to empty values and offline', () {
      final user = ChatUser.fromJson({});
      expect(user.name, '');
      expect(user.pushToken, '');
      expect(user.isOnline, isFalse);
    });
  });
}
