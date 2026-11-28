import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/flutterhotelbookingapp/utils/theme.dart';

class BlurIcon extends StatelessWidget {
  final double width;
  final double height;
  final EdgeInsetsGeometry? padding;
  final Icon icon;

  BlurIcon({
    this.width = 32,
    this.height = 32,
    required this.icon,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = ApplicationThemeProvider.get();
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
        child: Padding(
          padding: (padding == null ? EdgeInsets.all(0) : padding)!,
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: themeData.hoverColor,
            ),
            child: Center(child: icon),
          ),
        ),
      ),
    );
  }
}
