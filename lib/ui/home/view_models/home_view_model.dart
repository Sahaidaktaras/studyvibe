import 'package:flutter/material.dart';
import '../../../../domain/models/goal/goal.dart'; // Модель
import '../../../../data/repositories/goals/goals_repository.dart'; // Абстракція!
import '../widgets/goal_details_screen.dart';
class HomeViewModel with ChangeNotifier {

  final GoalsRepository _repository;

  HomeViewModel(this._repository) {

    // when repo call notifyListeners(),
    _repository.addListener(notifyListeners);
  }

  String get title => 'MYGOALS';
  bool get isLoading => _repository.isLoading;
  List<Goal> get goals => _repository.goals;

  Future<void> fetchGoals() async {
    await _repository.fetchGoals();
  }

  void toggleSubGoalStatus(String goalId, String subGoalId) {
    _repository.toggleSubGoalStatus(goalId, subGoalId);
  }

  // remove follow
  @override
  void dispose() {
    _repository.removeListener(notifyListeners);
    super.dispose();
  }
}