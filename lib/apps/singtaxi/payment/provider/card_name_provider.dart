import 'package:material_ui/material_ui.dart';

class CardNameProvider with ChangeNotifier {
  var _cardName = '';

  void setName(String name) {
    _cardName = name;
    notifyListeners();
  }

  get cardName => _cardName;
}
