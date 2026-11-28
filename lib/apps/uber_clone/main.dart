import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter_erp/apps/uber_clone/states/app_state.dart';
import 'screens/home.dart';

void main() {
  return runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider.value(value: AppState())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'uber clone',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(title: 'Uber clone'),
    );
  }
}
