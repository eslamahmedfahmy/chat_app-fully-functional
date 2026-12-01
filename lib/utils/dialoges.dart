import 'package:fluttertoast/fluttertoast.dart';
import 'package:material_ui/material_ui.dart';

class Dialogues {
  static void successDialogue(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(title),
      backgroundColor: Colors.green.shade400,
      behavior: SnackBarBehavior.floating,
    ));
  }

  static void errorDialogue(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(title),
      backgroundColor: Colors.red.shade400,
      behavior: SnackBarBehavior.floating,
    ));
  }

  /// Short native toast for quick confirmations such as "Text Copied!".
  static Future<bool?> toast(String message) {
    return Fluttertoast.showToast(msg: message);
  }
}
