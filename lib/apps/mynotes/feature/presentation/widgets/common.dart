



import 'package:material_ui/material_ui.dart';
//import 'package:flutter_icons/flutter_icons.dart';

void snackBarError({String? msg, GlobalKey<ScaffoldState>? scaffoldState}) {
  ScaffoldMessenger.of(scaffoldState!.currentContext!).showSnackBar(
    SnackBar(
      backgroundColor: Colors.red,
      duration: Duration(seconds: 3),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$msg"),
          //Icon(FontAwesome.exclamation_triangle)
        ],
      ),
    ),
  );
}