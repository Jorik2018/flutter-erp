import 'package:material_ui/material_ui.dart';

class BaseState extends ChangeNotifier {
  bool isLoading = false;

  setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
