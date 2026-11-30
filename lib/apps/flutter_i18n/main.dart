import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_erp/apps/flutter_i18n/translations.dart';
import 'package:flutter_erp/apps/flutter_i18n/translations_delegate.dart';
import 'package:provider/provider.dart';

class I18nDemoBody extends StatelessWidget {
  const I18nDemoBody({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<AppModel>();

    return Scaffold(
      appBar: AppBar(title: Text(Translations.of(context).title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Text(
                Translations.of(context).message,
                style: const TextStyle(fontSize: 18.0),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: model.toggleLanguage,
              child: Text(Translations.of(context).changeLanguage),
            ),
          ],
        ),
      ),
    );
  }
}

class I18nDemo extends StatelessWidget {
  const I18nDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<AppModel>();

    return MaterialApp(
      onGenerateTitle: (context) => Translations.of(context).title,
      localizationsDelegates: const [
        TranslationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: model.locale,
      supportedLocales: model.supportedLocales,
      home: const I18nDemoBody(),
    );
  }
}

class AppModel extends ChangeNotifier {
  static const _arabicLocale = Locale('ar');
  static const _englishLocale = Locale('en');
  static const _supportedLocales = [_englishLocale, _arabicLocale];

  Locale _locale = _arabicLocale;

  Locale get locale => _locale;
  List<Locale> get supportedLocales => _supportedLocales;

  void toggleLanguage() {
    _locale = _locale == _arabicLocale ? _englishLocale : _arabicLocale;
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppModel(),
      child: const I18nDemo(),
    ),
  );
}
