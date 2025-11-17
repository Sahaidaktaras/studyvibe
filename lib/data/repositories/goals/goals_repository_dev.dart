import '../../../domain/models/goal/goal.dart';
import 'goals_repository.dart';
import '../../services/local/local_data_service.dart';
import '../../../utils/result.dart'; // Ваш клас Result

class GoalRepositoryDev extends GoalsRepository {
  final LocalDataService _localDataService;

  GoalRepositoryDev(this._localDataService);

  List<Goal> _goals = [];
  bool _isLoading = false;
  @override
  List<Goal> get goals => _goals;
  @override
  bool get isLoading => _isLoading;

  @override
  Future<void> fetchGoals() async {
    _isLoading = true;
    notifyListeners();

    try {
      _goals = await _localDataService.getGoals();
    } catch (e) {
      _goals = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  @override
  void toggleSubGoalStatus(String goalId, String subGoalId) {
    try {
      final goal = _goals.firstWhere((g) => g.id == goalId);
      final subGoal = goal.subGoals.firstWhere((sg) => sg.id == subGoalId);
      subGoal.isCompleted = !subGoal.isCompleted;

      notifyListeners();
    } catch (e) {
      Result.error2("Помилка в toggleSubGoalStatus: $e");
    }
  }

  //proxy
  @override
  Future<Result<void>> addGoal(Goal goal) async {
    _goals.insert(0, goal);
    notifyListeners();

    return Result.ok(null);
  }

  @override
  Future<Result<void>> updateGoal(Goal goal) async {
    final index = _goals.indexWhere((g) => g.id == goal.id);
    if (index != -1) {
      _goals[index] = goal;
      notifyListeners();
      return Result.ok(null);
    }
    return Result.error2(Exception("Ціль не знайдено"));
  }
  @override
  Future<Result<void>> deleteGoal(String goalId) async {
    _goals.removeWhere((g) => g.id == goalId);
    notifyListeners();
    return Result.ok(null);
  }
}