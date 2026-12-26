import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_weight_request.g.dart';
part 'log_weight_request.freezed.dart';

@freezed
abstract class LogWeightRequest with _$LogWeightRequest {
  const factory LogWeightRequest({
    required String id,
    required double weight,
    required DateTime measuredAt,
    required String? note,
  }) = _LogWeightRequest;

  factory LogWeightRequest.fromJson(Map<String, dynamic> json) =>
      _$LogWeightRequestFromJson(json);
}
