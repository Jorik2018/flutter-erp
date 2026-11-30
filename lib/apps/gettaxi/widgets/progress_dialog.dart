import 'package:material_ui/material_ui.dart';
import 'package:flutter/painting.dart';
class ProgressDialog extends StatelessWidget {
  final String status;
  ProgressDialog({required this.status});
  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        height: 50,
        margin: EdgeInsets.all(16),
        width: double.infinity,
        child: Row(
          children: [
            SizedBox(width: 5),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
            ),
            SizedBox(width: 25),
            Text(status, style: TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
