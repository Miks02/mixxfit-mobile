import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/features/auth/widgets/auth_background_pattern.dart';
import 'package:mixxfit/features/auth/widgets/auth_logo.dart';
import 'package:mixxfit/features/auth/widgets/auth_motion.dart';
import 'package:mixxfit/features/auth/widgets/auth_sheet.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key, required this.form});

  final Widget form;

  static const _minLogoSpace = 96.0;
  static const _minSheetFraction = 0.4;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: context.colors.primary,
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            const Positioned.fill(child: AuthBackgroundPattern()),
            LayoutBuilder(
              builder: (context, constraints) {
                final height = constraints.maxHeight;
                final maxSheet =
                    height -
                    topPadding -
                    (keyboardOpen ? AppSpacing.lg : _minLogoSpace);
                final minSheet = keyboardOpen
                    ? 0.0
                    : (height * _minSheetFraction).clamp(0.0, maxSheet);
                return Column(
                  children: [
                    Expanded(child: AuthLogo(hidden: keyboardOpen)),
                    AuthSheet(
                      minHeight: minSheet,
                      maxHeight: maxSheet,
                      child: AnimatedSwitcher(
                        duration: AuthMotion.formSwitchDuration,
                        switchInCurve: Curves.easeOut,
                        switchOutCurve: Curves.easeIn,
                        layoutBuilder: (current, previous) => Stack(
                          alignment: Alignment.topCenter,
                          children: [...previous, ?current],
                        ),
                        child: form,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
