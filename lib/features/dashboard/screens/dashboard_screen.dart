import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/auth/providers/auth_notifier.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.lg,
          children: [
            Text("Test dashboard"),
            FilledButton(
              onPressed: ref.read(authProvider.notifier).logout,
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
