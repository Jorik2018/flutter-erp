import 'package:flutter_erp/AppShell.dart';
import 'package:flutter_erp/apps/covid/screens/covid_screen.dart';
import 'package:flutter_erp/apps/covidelivery/pages/home.dart';
import 'package:flutter_erp/apps/cryptomarket/Page/Home.dart';
import 'package:flutter_erp/apps/day16_shopping/app.dart' as day16Shopping;
import 'package:flutter_erp/apps/delivery_app/screens/home_screen.dart';
import 'package:flutter_erp/apps/e_commerce/screens/home/home-screen.dart';
import 'package:flutter_erp/apps/f_groceries/main.dart' as groceries;
import 'package:flutter_erp/apps/flutter_chat_demo/GoogleContactScreen.dart';
import 'package:flutter_erp/apps/flutter_todo/router.dart' as task;
import 'package:flutter_erp/apps/flutter_youtube/pages/feed_page/feed_page.dart';
import 'package:flutter_erp/apps/green_taxi/main.dart' as greenTaxi;
import 'package:flutter_erp/apps/gettaxi/screens/main_page.dart';
import 'package:flutter_erp/apps/hotelbooking/screen/main_screen_controller.dart';
import 'package:flutter_erp/apps/mylms/screens/app_navigation.dart';
import 'package:flutter_erp/apps/netflix_clone/presentation/screens/on_boarding_screen.dart';
import 'package:flutter_erp/apps/plantly/pages/plants_list/plants_list_page.dart';
import 'package:flutter_erp/apps/shop_app/router.dart' as shop;
import 'package:flutter_erp/apps/smart_home_dashboard/main.dart';
import 'package:flutter_erp/apps/verido/router.dart' as verido;
import 'package:flutter_erp/screens/HomeScreen.dart';
import 'package:flutter_erp/screens/LoginScreen.dart';
import 'package:flutter_erp/screens/PasswordScreen.dart';
import 'package:flutter_erp/screens/car_rental_screen.dart';
import 'package:flutter_erp/states/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/',

    redirect: (context, state) {
      final bool isPublicRoute = {
        '/login',
        '/password',
      }.contains(state.matchedLocation);

      // Mientras se comprueba la sesión, no redirigimos.
      if (authState.isLoading) {
        return null;
      }

      final bool isAuthenticated = authState.value != null;

      if (!isAuthenticated && !isPublicRoute) {
        return '/login';
      }

      if (isAuthenticated && state.matchedLocation == '/login') {
        return '/';
      }

      return null;
    },

    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/password',
        builder: (context, state) => const PasswordScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(child: child);
        },

        routes: [
          GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
          task.buildRouter(path: '/todo'),
          shop.buildRouter(path: '/shop'),
          day16Shopping.buildRouter(path: '/day16-shopping'),
          groceries.buildRouter(path: '/f-groceries'),
          greenTaxi.buildRouter(path: '/green-taxi'),
          GoRoute(
            path: '/youtube',
            builder: (context, state) => YouTubeFeedPage(),
          ),
          GoRoute(
            path: '/cryptomarket',
            builder: (context, state) => const CryptomarketHome(),
          ),
          GoRoute(
            path: '/hotelbooking',
            builder: (context, state) => MainScreenScreen(),
          ),
          GoRoute(
            path: '/delivery',
            builder: (context, state) => DeliveryHome(),
          ),

          GoRoute(
            path: '/ecommerce',
            builder: (context, state) => const ECommerceScreen(),
          ),
          verido.buildRouter(path: '/verido'),
          GoRoute(
            path: '/lms',
            builder: (context, state) => const LMSAppNavigation(),
          ),

          GoRoute(
            path: '/plantly',
            builder: (context, state) => PlantsListPage(),
          ),

          GoRoute(path: '/gettaxi', builder: (context, state) => GetTaxiPage()),
          GoRoute(
            path: '/smart-home-dashboard',
            builder: (context, state) => const SmartHomeDashboardPage(),
          ),

          GoRoute(
            path: '/flutter_taxi_app_onboarding',
            builder: (context, state) => OnBoardingScreen(),
          ),
          GoRoute(
            path: '/car-rental',
            builder: (context, state) => CarRentalScreen(),
          ),
          GoRoute(path: '/covid', builder: (context, state) => CovidScreen()),
          GoRoute(
            path: '/covid-delivery',
            builder: (context, state) => CovidDeliveryHome(),
          ),
          GoRoute(
            path: '/google-contact/:currentUserId',
            builder: (context, state) {
              final currentUserId = state.pathParameters['currentUserId']!;

              return GoogleContactScreen(currentUserId: currentUserId);
            },
          ),
        ],
      ),
    ],
  );
});
