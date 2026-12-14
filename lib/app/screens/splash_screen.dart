import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';

class SplashScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: AppSpacing.lg,
        children: [
          Center(
            child: SizedBox(
              width: 250,
              child: Image(image: AssetImage('assets/images/mixxfit_logo.png')),
            ),
          ),
          Text(
            "Loading workouts...",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
