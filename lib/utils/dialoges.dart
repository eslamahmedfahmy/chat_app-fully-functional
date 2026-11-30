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
}