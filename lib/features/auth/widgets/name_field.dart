import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:mixxfit/shared/widgets/app_reactive_text_field.dart';
import 'package:mixxfit/shared/widgets/input_prefix_icon.dart';

class NameField extends StatelessWidget {
  const NameField({
    super.key,
    required this.formControlName,
    required this.hint,
    required this.autofillHint,
    this.requiredMessage = 'This field is required',
  });

  final String formControlName;
  final String hint;
  final String autofillHint;
  final String requiredMessage;

  @override
  Widget build(BuildContext context) {
    return AppReactiveTextField<String>(
      formControlName: formControlName,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      textCapitalization: TextCapitalization.words,
      autocorrect: false,
      autofillHints: [autofillHint],
      validationMessages: {
        ValidationMessage.required: (_) => requiredMessage,
      },
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const InputPrefixIcon(FontAwesomeIcons.user, size: 18),
      ),
    );
  }
}
