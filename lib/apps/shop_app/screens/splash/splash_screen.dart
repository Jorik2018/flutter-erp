import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/shop_app/screens/splash/components/body.dart';
import 'package:flutter_erp/apps/shop_app/size_config.dart';

class SplashScreen extends StatelessWidget {
  static String routeName = "/splash";
  @override
  Widget build(BuildContext context) {
    // You have to call it on your starting screen
    SizeConfig().init(context);
    return Scaffold(
      body: Body(),
    );
  }
}
