import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/shared/theme/theme.dart';

class LegalText extends StatefulWidget {
  const LegalText({super.key});

  @override
  State<LegalText> createState() => _LegalTextState();
}

class _LegalTextState extends State<LegalText> {
  late final _terms = TapGestureRecognizer()
    ..onTap = () => context.showAppSnackBar('Terms & Conditions');
  late final _privacy = TapGestureRecognizer()
    ..onTap = () => context.showAppSnackBar('Privacy Policy');

  @override
  void dispose() {
    _terms.dispose();
    _privacy.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = context.textStyles.bodySmall?.copyWith(
      color: context.colors.onSurfaceVariant,
    );
    final link = base?.copyWith(
      color: context.colors.onSurface,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
    );
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          const TextSpan(text: 'By continuing, you agree to our '),
          TextSpan(text: 'Terms & Conditions', style: link, recognizer: _terms),
          const TextSpan(text: ' and '),
          TextSpan(text: 'Privacy Policy', style: link, recognizer: _privacy),
          const TextSpan(text: '.'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
