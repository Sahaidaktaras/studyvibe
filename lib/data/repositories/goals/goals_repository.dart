import 'package:flutter/foundation.dart';
import '../../../utils/result.dart';
import '../../../domain/models/goal/goal.dart';

abstract class GoalsRepository  {
  Future<Result<List<Goal>>> fetchGoals();
  Stream<List<Goal>> getGoalsStream();
  Future<Result<void>> addGoal(Goal goal);
  Future<Result<void>> updateGoal(Goal goal);
  Future<Result<void>> deleteGoal(String goalId);
}