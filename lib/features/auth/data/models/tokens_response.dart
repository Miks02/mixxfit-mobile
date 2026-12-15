import 'package:freezed_annotation/freezed_annotation.dart';

part 'tokens_response.freezed.dart';
part 'tokens_response.g.dart';

@freezed
abstract class TokensResponse with _$TokensResponse {
  const factory TokensResponse({
    required String accessToken,
    required DateTime accessTokenExpiresAt,
    required String refreshToken,
    required DateTime refreshTokenExpiresAt,
  }) = _TokensResponse;

  factory TokensResponse.fromJson(Map<String, dynamic> json) =>
      _$TokensResponseFromJson(json);
}
