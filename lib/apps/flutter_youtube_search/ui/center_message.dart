import 'package:material_ui/material_ui.dart';

class CenterMessage extends StatelessWidget {
  final String message;
  final IconData iconData;

  const CenterMessage({
    super.key,
    required this.message,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.6,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(iconData),
            const SizedBox(height: 5),
            Text(
              message,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
