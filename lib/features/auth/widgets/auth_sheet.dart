import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/features/auth/widgets/auth_motion.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class AuthSheet extends StatelessWidget {
  const AuthSheet({
    super.key,
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: minHeight, maxHeight: maxHeight),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.colors.surfaceDim,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xxl),
        ),
      ),
      child: AnimatedSize(
        duration: AuthMotion.duration,
        curve: AuthMotion.curve,
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.xxl,
            AppSpacing.xxxl,
            AppSpacing.xxl,
            AppSpacing.lg + bottomInset,
          ),
          child: child,
        ),
      ),
    );
  }
}
