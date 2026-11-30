
import 'package:flutter/widgets.dart';

class Translations {
  Translations(this.locale);

  final Locale locale;

  static Translations of(BuildContext context) {
    return Localizations.of<Translations>(context, Translations)!;
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'title': 'i18n Demo',
      'message': 'Hello World',
      'change_language': 'تبديل اللغة',
    },
    'ar': {
      'title': 'مثال i18n',
      'message': 'مرحباً',
      'change_language': 'Change language',
    },
  };

  Map<String, String> get _strings =>
      _localizedValues[locale.languageCode] ?? _localizedValues['en']!;

  String get title => _strings['title']!;

  String get message => _strings['message']!;

  String get changeLanguage => _strings['change_language']!;
}
