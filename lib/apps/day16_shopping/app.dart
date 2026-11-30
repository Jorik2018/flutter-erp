import 'package:flutter_erp/apps/day16_shopping/Pages/home_page.dart';
import 'package:flutter_erp/apps/day16_shopping/Pages/not_found.dart';
import 'package:flutter_erp/apps/day16_shopping/Pages/welcome.dart';
import 'package:flutter_erp/apps/day16_shopping/app_state.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

RouteBase buildRouter({required String path}) {
  final basePath = path.endsWith('/')
      ? path.substring(0, path.length - 1)
      : path;
  final appState = AppState();

  return GoRoute(
    path: basePath,
    redirect: (context, state) => state.uri.path == basePath
        ? '$basePath/welcome'
        : null,
    routes: [
      ShellRoute(
        builder: (context, state, child) => Provider<AppState>.value(
          value: appState,
          child: child,
        ),
        routes: [
          GoRoute(
            path: WelcomePage.routePath,
            name: WelcomePage.routeName,
            builder: (context, state) =>
                WelcomePage(homePath: '$basePath/${HomePage.routePath}'),
          ),
          GoRoute(
            path: HomePage.routePath,
            name: HomePage.routeName,
            builder: (context, state) => HomePage(),
          ),
          GoRoute(
            path: ':path(.*)',
            builder: (context, state) => NotFound(),
          ),
        ],
      ),
    ],
  );
}
