import 'package:flutter_erp/apps/driven/screens/main_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Driven',
      home: MainPage()
    );
  }
}

