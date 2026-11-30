import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/widgets.dart';
import 'package:flutter_erp/apps/flutter_i18n/translations.dart';

class TranslationsDelegate extends LocalizationsDelegate<Translations> {
  const TranslationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      const {'en', 'ar'}.contains(locale.languageCode);

  @override
  Future<Translations> load(Locale locale) =>
      SynchronousFuture(Translations(locale));

  @override
  bool shouldReload(TranslationsDelegate old) => false;
}
