import 'package:material_ui/material_ui.dart';

class VerticalSpacer extends StatelessWidget {
  const VerticalSpacer({
    this.space = 16.0,
    Key? key,
  }) : super(key: key);
  final double space;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: space,
    );
  }
}
