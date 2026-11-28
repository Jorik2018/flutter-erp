import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/flutter_multi_language/localization/Language/language_en.dart';
import 'package:flutter_erp/apps/flutter_multi_language/localization/Language/language_hi.dart';
import 'package:flutter_erp/apps/flutter_multi_language/localization/Language/languages.dart';

class AppLocalizationsDelegate extends LocalizationsDelegate<Languages> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'hi'].contains(locale.languageCode);

  @override
  Future<Languages> load(Locale locale) => _load(locale);

  static Future<Languages> _load(Locale locale) async {
    switch (locale.languageCode) {
      case 'en':
        return LanguageEn();

      case 'hi':
        return LanguageHi();
      default:
        return LanguageEn();
    }
  }

  @override
  bool shouldReload(LocalizationsDelegate<Languages> old) => false;
}
