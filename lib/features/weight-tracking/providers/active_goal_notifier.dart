import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/features/weight-tracking/data/models/last_goal_response.dart';
import 'package:mixxfit/features/weight-tracking/data/weight_tracking_repository.dart';

class ActiveGoalNotifier extends AsyncNotifier<LastGoalResponse> {
  WeightTrackingRepository get _repository =>
      ref.read(weightTrackingRepositoryProvider);

  @override
  Future<LastGoalResponse> build() => _repository.getLastGoal();
}

final activeGoalProvider = AsyncNotifierProvider<ActiveGoalNotifier, LastGoalResponse>(
  ActiveGoalNotifier.new,
);
