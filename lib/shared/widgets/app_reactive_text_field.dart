import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AppReactiveTextField<T> extends ReactiveFocusableFormField<T, String> {
  AppReactiveTextField({
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.valueAccessor,
    super.showErrors,
    super.focusNode,
    InputDecoration decoration = const InputDecoration(),
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextCapitalization textCapitalization = TextCapitalization.none,
    Iterable<String>? autofillHints,
    bool obscureText = false,
    int? minLines,
    int? maxLines = 1,
    bool autocorrect = true,
    bool enableSuggestions = true,
    ReactiveFormFieldCallback<T>? onSubmitted,
    ReactiveFormFieldCallback<T>? onChanged,
  }) : super(
         builder: (field) {
           final state = field as _AppReactiveTextFieldState<T>;
           return TextField(
             controller: state._controller,
             focusNode: state.focusNode,
             enabled: field.control.enabled,
             decoration: decoration.copyWith(errorText: field.errorText),
             keyboardType: keyboardType,
             textInputAction: textInputAction,
             textCapitalization: textCapitalization,
             autofillHints: autofillHints,
             obscureText: obscureText,
             minLines: minLines,
             maxLines: maxLines,
             autocorrect: autocorrect,
             enableSuggestions: enableSuggestions,
             onSubmitted: onSubmitted == null
                 ? null
                 : (_) => onSubmitted(field.control),
             onChanged: (value) {
               field.didChange(value);
               onChanged?.call(field.control);
             },
           );
         },
       );

  @override
  ReactiveFormFieldState<T, String> createState() =>
      _AppReactiveTextFieldState<T>();
}

class _AppReactiveTextFieldState<T>
    extends ReactiveFocusableFormFieldState<T, String> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: value ?? '');
  }

  @override
  void onControlValueChanged(dynamic value) {
    final text = value?.toString() ?? '';
    if (_controller.text != text) {
      _controller.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
    super.onControlValueChanged(value);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
