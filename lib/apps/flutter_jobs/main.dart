
import 'dart:core';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/flutter_jobs/JoblistScreen.dart';


void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Jobs",
      initialRoute: '/',
      routes: {
        '/': (context) => JobListScreen(),
      },
    ),
  );
}



