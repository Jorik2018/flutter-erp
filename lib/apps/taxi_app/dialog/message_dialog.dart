import 'package:material_ui/material_ui.dart';

class MessageDialog {
  static void showMessageDialog(
    BuildContext context,
    String title,
    String msg,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(msg),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(MessageDialog);
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}
