import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/singtaxi/constanst.dart';

class StateProvider with ChangeNotifier {
  var _currentState = InputState.number;

  void moveNextState() {
    if (InputState.number == _currentState) {
      _currentState = InputState.name;
    } else if (InputState.name == _currentState) {
      _currentState = InputState.validate;
    } else {
      _currentState = InputState.CVV;
    }
    print(_currentState);
    //notifyListeners();
  }

  InputState getCurrentState() {
    return _currentState;
  }
}
