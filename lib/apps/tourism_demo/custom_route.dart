import 'package:material_ui/material_ui.dart';

class MyCustomRoute<T> extends MaterialPageRoute<T> {
  final String initialRouteName;

  MyCustomRoute({
    WidgetBuilder? builder,
    RouteSettings? settings,
    required this.initialRouteName,
  }) : super(builder: builder!, settings: settings);

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (settings.name == initialRouteName) return child;
    // Fades between routes. (If you don't want any animation,
    // just return child.)
    return FadeTransition(opacity: animation, child: child);
  }
}
