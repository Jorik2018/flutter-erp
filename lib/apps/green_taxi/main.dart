import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/add_credit_card_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/book_taxi_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/credit_card_page.dart';

import 'package:flutter_erp/apps/green_taxi/ui/pages/rate_driver_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/ride_details_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/ride_history_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/taxi_movement_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/settings_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/support_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/promo_code_page.dart';

import 'package:flutter_erp/apps/green_taxi/ui/pages/otp_page.dart';
import 'package:flutter_erp/apps/green_taxi/ui/pages/phone_reg_page.dart';
import 'package:go_router/go_router.dart';

RouteBase buildRouter({required String path}) {
  return GoRoute(
    path: path,
    builder: (context, state) => const GreenTaxiNavigator(),
  );
}

class GreenTaxiNavigator extends StatelessWidget {
  const GreenTaxiNavigator({super.key});

  static final Map<String, WidgetBuilder> _routes = {
    '/': (context) => PhoneRegPage(),
    PhoneRegPage.routeName: (context) => PhoneRegPage(),
    OtpPage.routeName: (context) => OtpPage(),
    BookTaxiPage.routeName: (context) => BookTaxiPage(),
    TaxiMovementPage.routeName: (context) => TaxiMovementPage(),
    RideHistoryPage.routeName: (context) => RideHistoryPage(),
    SettingsPage.routeName: (context) => SettingsPage(),
    SupportPage.routeName: (context) => SupportPage(),
    PromoCodePage.routeName: (context) => PromoCodePage(),
    CreditCardPage.routeName: (context) => CreditCardPage(),
    AddCreditCardPage.routeName: (context) => AddCreditCardPage(),
    RateDriverPage.routeName: (context) => RateDriverPage(),
    RideDetailsPage.routeName: (context) => RideDetailsPage(),
  };

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: '/',
      onGenerateRoute: (settings) {
        final builder = _routes[settings.name];
        if (builder == null) {
          throw FlutterError('Unknown Green Taxi route: ${settings.name}');
        }

        return MaterialPageRoute<void>(builder: builder, settings: settings);
      },
    );
  }
}
