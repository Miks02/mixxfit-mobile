import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/app/network/dio_provider.dart';
import 'package:mixxfit/app/pagination/cursor_page.dart';
import 'package:mixxfit/features/weight-tracking/data/models/last_goal_response.dart';
import 'package:mixxfit/features/weight-tracking/data/models/log_weight_request.dart';
import 'package:mixxfit/features/weight-tracking/data/models/log_weight_response.dart';
import 'package:mixxfit/features/weight-tracking/data/models/weight_entry_item.dart';
import 'package:mixxfit/features/weight-tracking/data/models/weight_summary_response.dart';

const pageLimit = 20;

class WeightTrackingRepository {
  final Dio _dio;

  new({required this._dio});

  Future<WeightSummaryResponse> getSummary() async {
    final response = await _dio.get<Map<String, dynamic>>(
      "/weight-tracking/summary",
      queryParameters: {'limit': pageLimit},
    );

    return WeightSummaryResponse.fromJson(response.data!);
  }

  Future<CursorPage<WeightEntryItem>> getPagedWeightEntries(
    String? cursor,
  ) async {
    final response = await _dio.get<Map<String, dynamic>>(
      "/weight-tracking/entries/history",
      queryParameters: {'limit': pageLimit, 'cursor': cursor},
    );

    return CursorPage.fromJson(
      response.data!,
      (json) => WeightEntryItem.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<LastGoalResponse> getLastGoal() async {
    final response = await _dio.get<Map<String, dynamic>>(
      "/weight-tracking/goals/last",
    );

    return LastGoalResponse.fromJson(response.data!);
  }

  Future<LogWeightResponse> logWeight(LogWeightRequest model) async {
    final request = model.toJson();

    final response = await _dio.post<Map<String, dynamic>>(
      "/weight-tracking/entries",
      data: request,
    );

    final data = LogWeightResponse.fromJson(response.data!);

    return data;
  }
}

final weightTrackingRepositoryProvider = Provider<WeightTrackingRepository>(
  (ref) => WeightTrackingRepository(dio: ref.watch(dioProvider)),
);
