import 'package:material_ui/material_ui.dart';

class ToggleFormField extends FormField<bool> {
  ToggleFormField({
    required FormFieldSetter<bool> onSaved,
    bool initialValue = false,
  }) : super(
          onSaved: onSaved,
          initialValue: initialValue,
          builder: (FormFieldState<bool> state) {
            return Container(
              height: 60.0,
              child: TextButton(
                child: state.value!
                    ? Icon(Icons.check)
                    : Icon(Icons.check_box_outline_blank),
                onPressed: () {
                  state.didChange(!(state.value!));
                },
              ),
            );
          },
        );
}
