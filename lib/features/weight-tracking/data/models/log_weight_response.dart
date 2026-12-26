import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_weight_response.g.dart';
part 'log_weight_response.freezed.dart';

@freezed
abstract class LogWeightResponse with _$LogWeightResponse {
  const factory LogWeightResponse({
    required String id,
    required double weight,
    required DateTime measuredAt,
    required String? note,
    required int version,
    required String? completedGoalId,
  }) = _LogWeightResponse;

  factory LogWeightResponse.fromJson(Map<String, dynamic> json) =>
      _$LogWeightResponseFromJson(json);
}
