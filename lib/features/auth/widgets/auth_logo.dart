import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/features/auth/widgets/auth_motion.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key, required this.hidden});

  final bool hidden;

  static const _widthFactor = 0.62;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: AnimatedOpacity(
        duration: AuthMotion.duration,
        curve: AuthMotion.curve,
        opacity: hidden ? 0 : 1,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * _widthFactor,
              ),
              child: Image.asset(
                'assets/images/mixxfit_logo.png',
                semanticLabel: 'MixxFit',
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
