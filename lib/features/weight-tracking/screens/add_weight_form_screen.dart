import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/factories/weight_factories.dart';
import 'package:mixxfit/features/weight-tracking/providers/active_goal_notifier.dart';
import 'package:mixxfit/features/weight-tracking/providers/weight_entries_notifier.dart';
import 'package:mixxfit/features/weight-tracking/widgets/weight_wheel.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/utils/date_formatter.dart';
import 'package:mixxfit/shared/widgets/app_button.dart';
import 'package:mixxfit/shared/widgets/app_reactive_text_field.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AddWeightFormScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AddWeightFormScreen> createState() =>
      _AddWeightFormScreenState();
}

class _AddWeightFormScreenState extends ConsumerState<AddWeightFormScreen> {
  final _form = AddWeightFormFactory.create();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _pickMeasuredAt(AbstractControl<DateTime> control) async {
    final now = DateTime.now();
    final current = control.value ?? now;

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2020),
      lastDate: now,
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );
    if (pickedTime == null || !mounted) return;

    control.value = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  Future<void> _submit(double weight, DateTime measuredAt, String? note) async {
    try {
      _isSubmitting = true;
      await ref
          .read(weightEntriesNotifierProvider.notifier)
          .logWeight(weight, measuredAt, note);

      ref.invalidate(activeGoalProvider);

      if (!mounted) return;

      context.pop();
    } catch (error) {
      if (!mounted) return;

      context.showAppSnackBar(
        "An error occured while trying to log weight",
        type: AppSnackBarType.error,
      );
    } finally {
      _isSubmitting = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log New Entry')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xxxl,
        ),
        child: Center(
          child: ReactiveForm(
            formGroup: _form,
            child: Column(
              spacing: AppSpacing.md,
              children: [
                ReactiveValueListenableBuilder<DateTime>(
                  formControlName: AddWeightFormFactory.measuredAt,
                  builder: (context, control, child) => TextButton(
                    onPressed: () => _pickMeasuredAt(control),
                    child: Text(control.value?.fullDateTime ?? 'Pick a date'),
                  ),
                ),
                AppReactiveTextField<String>(
                  formControlName: AddWeightFormFactory.notes,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 3,
                  maxLines: 6,
                  validationMessages: {
                    ValidationMessage.maxLength: (_) =>
                        'Notes can have up to 500 characters',
                  },
                  decoration: const InputDecoration(hintText: 'Notes'),
                ),
                SizedBox(height: AppSpacing.xxxl),
                ReactiveValueListenableBuilder<double>(
                  formControlName: AddWeightFormFactory.weight,
                  builder: (context, control, child) => WeightWheel(
                    weight: control.value ?? AddWeightFormFactory.defaultWeight,
                    onChanged: (weight) => control.value = weight,
                  ),
                ),
                AppButton(
                  isLoading: _isSubmitting,
                  label: 'Save',
                  variant: AppButtonVariant.success,
                  onPressed: () => _submit(
                    _form.control('weight').value,
                    _form.control('measuredAt').value,
                    _form.control('notes').value,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
