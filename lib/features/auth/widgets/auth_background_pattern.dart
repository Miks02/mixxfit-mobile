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
