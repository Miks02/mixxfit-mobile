import 'package:freezed_annotation/freezed_annotation.dart';

part 'cursor_page.g.dart';
part 'cursor_page.freezed.dart';

@Freezed(genericArgumentFactories: true)
abstract class CursorPage<T> with _$CursorPage<T> {
  const factory CursorPage({
    required List<T> items,
    required String? nextCursor,
  }) = _CursorPage<T>;

  factory CursorPage.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$CursorPageFromJson(json, fromJsonT);
}