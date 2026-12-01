import 'package:shared_preferences/shared_preferences.dart';

/// Remembers the email of the last successful login so the login form can
/// prefill it. Only the email is stored, never the password.
class LoginPrefs {
  LoginPrefs._();

  static const emailKey = 'last_login_email';

  static Future<void> saveEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final trimmed = email.trim();
    if (trimmed.isEmpty) {
      await prefs.remove(emailKey);
    } else {
      await prefs.setString(emailKey, trimmed);
    }
  }

  static Future<String?> readEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(emailKey);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(emailKey);
  }
}
