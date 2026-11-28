import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/singtaxi/constanst.dart';

Size textSize(String text, TextStyle style) {
  final TextPainter textPainter = TextPainter(
    text: TextSpan(text: text, style: style),
    maxLines: 1,
    textDirection: TextDirection.ltr,
  )..layout(minWidth: 0, maxWidth: double.infinity);
  return textPainter.size;
}

CardCompany? getCardCompany(String number) {}
