import 'package:flutter_erp/apps/verido/screens/Assignment5.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_erp/apps/verido/widgets/Drawer.dart';

class VeridoApp extends StatelessWidget {
  const VeridoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyHomePage();
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SizedBox(
        width: MediaQuery.of(context).size.width * 0.65,
        child: DrawerWidget(),
      ),
      body: Assignment5(),
    );
  }
}
