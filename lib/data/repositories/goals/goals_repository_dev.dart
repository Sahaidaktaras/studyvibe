import '../../../domain/models/goal/goal.dart';
import 'goals_repository.dart';
import '../../services/local/local_data_service.dart';
import '../../../utils/result.dart'; // Ваш клас Result

class GoalRepositoryDev implements GoalsRepository {
  final LocalDataService _localDataService;


  List<Goal> _goalsCache = [];

  GoalRepositoryDev(this._localDataService);

  @override
  Future<Result<List<Goal>>> fetchGoals() async {
    try {
      final goals = await _localDataService.getGoals();
      _goalsCache = goals;
      return Result.ok(_goalsCache);
    } catch (e) {
      return Result.error2(Exception("Помилка завантаження: $e"));
    }
  }


  @override
  Future<Result<void>> addGoal(Goal goal) async {
    try {
      _goalsCache.insert(0, goal);
      return Result.ok(null);
    } catch (e) {
      return Result.error2(Exception("Не вдалося додати ціль"));
    }
  }

  @override
  Future<Result<void>> updateGoal(Goal goal) async {
    try {
      final index = _goalsCache.indexWhere((g) => g.id == goal.id);
      if (index != -1) {
        _goalsCache[index] = goal;
        // _localDataService.saveGoals(_goalsCache); // Зберігаємо
        return Result.ok(null);
      }
      return Result.error2(Exception("Ціль не знайдено"));
    } catch (e) {
      return Result.error2(Exception("Помилка оновлення: $e"));
    }
  }

  @override
  Future<Result<void>> deleteGoal(String goalId) async {
    try {
      _goalsCache.removeWhere((g) => g.id == goalId);
      // _localDataService.saveGoals(_goalsCache); // Зберігаємо
      return Result.ok(null);
    } catch (e) {
      return Result.error2(Exception("Помилка видалення"));
    }
  }

  @override
  Stream<List<Goal>> getGoalsStream() {
    // TODO: implement getGoalsStream
    throw UnimplementedError();
  }

}