import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:mixxfit/shared/widgets/app_reactive_text_field.dart';
import 'package:mixxfit/shared/widgets/input_prefix_icon.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key, required this.formControlName});

  final String formControlName;

  @override
  Widget build(BuildContext context) {
    return AppReactiveTextField<String>(
      formControlName: formControlName,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      validationMessages: {
        ValidationMessage.required: (_) => 'Email is required',
        ValidationMessage.email: (_) => 'Enter a valid email',
      },
      decoration: const InputDecoration(
        hintText: 'Email address',
        prefixIcon: InputPrefixIcon(FontAwesomeIcons.envelope, size: 18),
      ),
    );
  }
}
