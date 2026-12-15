import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/widgets/input_prefix_icon.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:mixxfit/shared/widgets/app_reactive_text_field.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.formControlName,
    required this.hint,
    required this.validationMessages,
    this.helperText,
    this.textInputAction = TextInputAction.next,
    this.autofillHints = const [AutofillHints.password],
    this.onSubmitted,
  });

  final String formControlName;
  final String hint;
  final Map<String, ValidationMessageFunction> validationMessages;
  final String? helperText;
  final TextInputAction textInputAction;
  final Iterable<String> autofillHints;
  final VoidCallback? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final onSubmitted = widget.onSubmitted;
    return AppReactiveTextField<String>(
      formControlName: widget.formControlName,
      obscureText: _obscure,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      validationMessages: widget.validationMessages,
      onSubmitted: onSubmitted == null ? null : (_) => onSubmitted(),
      decoration: InputDecoration(
        hintText: widget.hint,
        helperText: widget.helperText,
        prefixIcon: const InputPrefixIcon(FontAwesomeIcons.lock, size: 18),
        suffixIcon: IconButton(
          tooltip: _obscure ? 'Show password' : 'Hide password',
          onPressed: () => setState(() => _obscure = !_obscure),
          icon: FaIcon(
            _obscure ? FontAwesomeIcons.eye : FontAwesomeIcons.eyeSlash,
            size: 18,
          ),
        ),
      ),
    );
  }
}
