import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/openflutterecommerce/config/theme.dart';

class OpenFlutterLabelRightCheckbox extends StatefulWidget {
  final bool? checked;
  final String? title;
  final Function(bool)? onChanged;
  final double? width;

  const OpenFlutterLabelRightCheckbox({
    Key? key,
    this.checked,
    this.title,
    this.onChanged,
    this.width,
  }) : super(key: key);

  @override
  _OpenFlutterLabelRightCheckboxState createState() =>
      _OpenFlutterLabelRightCheckboxState();
}

class _OpenFlutterLabelRightCheckboxState
    extends State<OpenFlutterLabelRightCheckbox> {
  bool? _checked;

  @override
  void initState() {
    _checked = widget.checked;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var _theme = Theme.of(context);
    return InkWell(
      onTap: (() => {changeCheckboxValue(!_checked!)}),
      child: Container(
        child: Row(
          children: <Widget>[
            Container(
              width: widget.width! - 50,
              child: Text(
                widget.title!,
                style: _theme.textTheme.headlineLarge!.copyWith(
                  color: _checked!
                      ? _theme.highlightColor
                      : _theme.primaryColor,
                ),
              ),
            ),
            Container(
              child: Checkbox(
                checkColor: AppColors.white,
                value: _checked,
                onChanged: (bool? value) {
                  changeCheckboxValue(value);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void changeCheckboxValue(newValue) {
    widget.onChanged!(newValue!);
    setState(() {
      _checked = newValue;
    });
  }
}
