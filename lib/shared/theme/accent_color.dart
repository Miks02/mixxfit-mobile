import 'package:material_ui/material_ui.dart';

/// A decorative hue that does not mean anything by itself (unlike success or
/// error). Features pick one and pass it to a widget: a stat card badge, a
/// chart series, a legend dot...
///
/// - [color]: the strong shade. Icons, chart lines/bars, dots.
/// - [container]: a light wash of the hue for backgrounds (badge circle).
///
/// [color] is always >= 3:1 on [container] and on a card surface, in both
/// themes (checked in `app_theme_test.dart`).
@immutable
class AccentColor {
  const AccentColor({required this.color, required this.container});

  final Color color;
  final Color container;

  static AccentColor lerp(AccentColor a, AccentColor b, double t) =>
      AccentColor(
        color: Color.lerp(a.color, b.color, t)!,
        container: Color.lerp(a.container, b.container, t)!,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccentColor &&
          color == other.color &&
          container == other.container;

  @override
  int get hashCode => Object.hash(color, container);
}
