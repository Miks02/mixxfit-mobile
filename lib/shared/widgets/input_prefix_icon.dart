import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

class InputPrefixIcon extends StatelessWidget {
  const InputPrefixIcon(this.icon, {super.key, this.size = 18});

  final FaIconData icon;
  final double size;

  static const _boxSize = 48.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _boxSize,
      child: Center(child: FaIcon(icon, size: size)),
    );
  }
}
