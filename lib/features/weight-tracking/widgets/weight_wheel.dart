import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class WeightWheel extends StatefulWidget {
  const new({super.key, required this.weight, required this.onChanged});

  final double weight;
  final ValueChanged<double> onChanged;

  @override
  State<WeightWheel> createState() => _WeightWheelState();
}

class _WeightWheelState extends State<WeightWheel> {
  late final _whole = FixedExtentScrollController(
    initialItem: widget.weight.floor() - 1,
  );
  late final _decimal = FixedExtentScrollController(
    initialItem: (widget.weight * 10).round() % 10,
  );

  @override
  void dispose() {
    _whole.dispose();
    _decimal.dispose();
    super.dispose();
  }

  void _onChanged(int _) =>
      widget.onChanged(_whole.selectedItem + 1 + _decimal.selectedItem / 10);

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;

    return Column(
      spacing: AppSpacing.md,
      children: [
        Text("Set Weight", style: context.textStyles.titleMedium),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                NumberWheel(
                  controller: _whole,
                  firstNumber: 1,
                  count: 500,
                  onChanged: _onChanged,
                ),
                Text('.', style: textStyles.headlineSmall),
                NumberWheel(
                  controller: _decimal,
                  count: 10,
                  onChanged: _onChanged,
                ),
                Text('kg', style: textStyles.titleMedium),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class NumberWheel extends StatelessWidget {
  const NumberWheel({
    super.key,
    required this.controller,
    required this.count,
    this.firstNumber = 0,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final int count;
  final int firstNumber;

  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 300,
      child: ListWheelScrollView.useDelegate(
        controller: controller,
        itemExtent: 40,
        physics: const FixedExtentScrollPhysics(),
        diameterRatio: 100,
        overAndUnderCenterOpacity: 0.4,
        onSelectedItemChanged: (i) => onChanged(firstNumber + i),
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: count,
          builder: (_, i) => Center(
            child: Text(
              '${firstNumber + i}',
              style: const TextStyle(fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}
