import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/netflix_clone/presentation/widgets/theme/custom_theme.dart';

import 'presentation/screens/splash_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflix Clone',
      theme: darkTheme,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
