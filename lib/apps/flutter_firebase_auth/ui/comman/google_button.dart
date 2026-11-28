import 'package:material_ui/material_ui.dart';

class GoogleButton extends StatelessWidget {
  final VoidCallback _onPressed;
  const GoogleButton({super.key, required VoidCallback onPressed})
    : _onPressed = onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: _onPressed, child: Text('Registration'));
  }
}
