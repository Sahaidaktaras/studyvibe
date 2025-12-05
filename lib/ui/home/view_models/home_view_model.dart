import 'package:flutter/material.dart';
import 'dart:async';
import '../../../../domain/models/goal/goal.dart';
import '../../../../data/repositories/goals/goals_repository.dart';
import 'package:flutter/foundation.dart';


class HomeViewModel extends ChangeNotifier {
  final GoalsRepository _repository;

  HomeViewModel(this._repository) ;

  List<Goal> _goals = [];
  bool _isLoading = true;
  String? _errorMessage;
  StreamSubscription<List<Goal>>? _goalsSubscription;

  // Гетери для UI
  String get title => 'MYGOALS';
  List<Goal> get goals => _goals;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void startListeningToUserGoals() {
    _goalsSubscription?.cancel();

    _isLoading = true;
    notifyListeners();

    _goalsSubscription = _repository.getGoalsStream().listen(
          (updatedGoals) {
        _goals = updatedGoals;
        _isLoading = false;
        notifyListeners();
      },
      onError: (error) {
        print("Stream error: $error");
        _goals = [];
        _isLoading = false;
        notifyListeners();
      },
    );
  }
  
  @override
  void dispose() {
    _goalsSubscription?.cancel();
    super.dispose();
  }
  // Завантаження даних
  Future<void> loadGoals() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _repository.fetchGoals();

    _isLoading = false;

    if (result.isOk) {
      _goals = result.value!;
    } else {
      _errorMessage = result.error?.toString();
    }

    notifyListeners();
  }

  Future<void> addGoal(Goal goal) async {

    final result = await _repository.addGoal(goal);

    if (result.isOk) {
      _goals.insert(0, goal);
      notifyListeners();
    } else {

    }
  }

  Future<void> toggleSubGoal(String goalId, String subGoalId) async {
    final goalIndex = _goals.indexWhere((g) => g.id == goalId);
    if (goalIndex == -1) return;
    var goal = _goals[goalIndex];
    final subGoal = goal.subGoals.firstWhere((sg) => sg.id == subGoalId);
    subGoal.isCompleted = !subGoal.isCompleted;

    notifyListeners();

    // відправляємо зміни в репозиторій
    final result = await _repository.updateGoal(goal);

    if (!result.isOk) {
      subGoal.isCompleted = !subGoal.isCompleted;
      notifyListeners();
    }
  }

  Future<void> deleteGoal(String goalId) async {
    final result = await _repository.deleteGoal(goalId);
    if (result.isOk) {
      _goals.removeWhere((g) => g.id == goalId);
      notifyListeners();
    }
  }
}