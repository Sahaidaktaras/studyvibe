import 'package:flutter/foundation.dart';
import '../../../utils/result.dart';
import '../../../domain/models/goal/goal.dart';

abstract class GoalsRepository extends ChangeNotifier {
  List<Goal> get goals;
  Future<void> fetchGoals();
  bool get isLoading;
  Future<Result<void>> addGoal(Goal goal);
  Future<Result<void>> updateGoal(Goal goal);
  Future<Result<void>> deleteGoal(String goalId);
  void toggleSubGoalStatus(String goalId, String subGoalId);
}