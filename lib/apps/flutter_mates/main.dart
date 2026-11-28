import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/flutter_mates/ui/friends/friends_list_page.dart';

class FlutterMatesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF850DD),
        ),
      ),
      home:  FriendsListPage(),
    );
  }
}