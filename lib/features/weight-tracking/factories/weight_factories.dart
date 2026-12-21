import 'package:reactive_forms/reactive_forms.dart';

abstract final class AddWeightFormFactory {
  static const String measuredAt = 'measuredAt';
  static const String notes = 'notes';
  static const String weight = 'weight';

  static const double defaultWeight = 70;

  static FormGroup create() => FormGroup({
    weight: FormControl<double>(
      value: defaultWeight,
      validators: [Validators.required],
    ),
    notes: FormControl<String>(validators: [Validators.maxLength(500)]),
    measuredAt: FormControl<DateTime>(
      value: DateTime.now(),
      validators: [Validators.required, Validators.delegate(maxMeasuredDate)],
    ),
  });
}

Map<String, dynamic>? maxMeasuredDate(AbstractControl<dynamic> control) {
  final value = control.value as DateTime?;

  if (value == null) return null;

  return value.isAfter(DateTime.now()) ? {'maxMeasuredDate': true} : null;
}
