import 'package:material_ui/material_ui.dart';

class SkillsShowcase extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;

    return  Center(
      child:  Text(
        'Skills: TODO',
        style: textTheme.titleMedium?.copyWith(color: Colors.white),
      ),
    );
  }
}
