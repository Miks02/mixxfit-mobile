import 'package:material_ui/material_ui.dart';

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
