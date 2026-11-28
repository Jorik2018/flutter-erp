import 'package:material_ui/material_ui.dart';


abstract class Languages {
  static Languages of(BuildContext context) {
    return Localizations.of<Languages>(context, Languages)!;
  }

  String get appName;

  String get labelWelcome;

  String get labelInfo;

  String get labelChangeLanguage;

  String get labelSelectLanguage;
}
