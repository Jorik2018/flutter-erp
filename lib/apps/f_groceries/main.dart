import 'dart:async';

import 'package:flutter_erp/apps/f_groceries/HomeScreen.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

RouteBase buildRouter({required String path}) {
  return GoRoute(
    path: path,
    builder: (context, state) => const MyHomePage(title: 'Groceries'),
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(seconds: 3), _navigationPage);
  }

  void _navigationPage() {
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => Home_screen()),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: Colors.white),
      child: Container(
        color: Colors.black12,
        margin: const EdgeInsets.all(30),
        width: 250,
        height: 250,
        child: Image.asset('assets/images/gro.jpg'),
      ),
    );
  }
}
