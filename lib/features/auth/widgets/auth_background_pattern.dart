import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/shared/theme/theme.dart';

class AuthBackgroundPattern extends StatelessWidget {
  const AuthBackgroundPattern({super.key});

  static const _items = [
    (FontAwesomeIcons.dumbbell, 0.06, 0.08, 48.0, -0.4),
    (FontAwesomeIcons.personRunning, 0.78, 0.05, 42.0, 0.2),
    (FontAwesomeIcons.heartPulse, 0.40, 0.03, 34.0, 0.0),
    (FontAwesomeIcons.stopwatch, 0.86, 0.24, 38.0, 0.3),
    (FontAwesomeIcons.fireFlameCurved, 0.04, 0.27, 40.0, -0.2),
    (FontAwesomeIcons.personBiking, 0.70, 0.33, 44.0, -0.3),
    (FontAwesomeIcons.droplet, 0.22, 0.36, 30.0, 0.4),
    (FontAwesomeIcons.spa, 0.45, 0.30, 30.0, 0.0),
    (FontAwesomeIcons.appleWhole, 0.08, 0.45, 34.0, 0.3),
    (FontAwesomeIcons.weightHanging, 0.36, 0.48, 36.0, -0.2),
    (FontAwesomeIcons.personSwimming, 0.62, 0.43, 40.0, 0.2),
    (FontAwesomeIcons.medal, 0.88, 0.47, 32.0, -0.3),
    (FontAwesomeIcons.bolt, 0.20, 0.55, 30.0, 0.4),
    (FontAwesomeIcons.bed, 0.74, 0.56, 34.0, -0.1),
  ];

  @override
  Widget build(BuildContext context) {
    final color = context.colors.onPrimary.withValues(alpha: 0.08);
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, c) => Stack(
          children: [
            for (final (icon, x, y, size, angle) in _items)
              Positioned(
                left: c.maxWidth * x,
                top: c.maxHeight * y,
                child: Transform.rotate(
                  angle: angle,
                  child: FaIcon(icon, size: size, color: color),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
