import 'package:chat_app_fully_functional/utils/login_prefs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('nothing is stored at first', () async {
    expect(await LoginPrefs.readEmail(), isNull);
  });

  test('saves the trimmed email and reads it back', () async {
    await LoginPrefs.saveEmail('  a@b.com ');
    expect(await LoginPrefs.readEmail(), 'a@b.com');
  });

  test('an empty email clears the stored value', () async {
    await LoginPrefs.saveEmail('a@b.com');
    await LoginPrefs.saveEmail('  ');
    expect(await LoginPrefs.readEmail(), isNull);
  });

  test('never stores anything but the email key', () async {
    await LoginPrefs.saveEmail('a@b.com');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys(), {LoginPrefs.emailKey});
  });

  test('clear removes the email', () async {
    await LoginPrefs.saveEmail('a@b.com');
    await LoginPrefs.clear();
    expect(await LoginPrefs.readEmail(), isNull);
  });
}
