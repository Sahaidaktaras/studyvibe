import 'package:flutter/material.dart';
import 'dart:async';
import '../../../../domain/models/goal/goal.dart';
import '../../../../data/repositories/goals/goals_repository.dart';
import '../widgets/goal_details_screen.dart';
import 'package:flutter/foundation.dart';
import '../../../domain/models/goal/goal.dart';
import '../../../utils/result.dart';


class HomeViewModel extends ChangeNotifier {
  final GoalsRepository _repository;

  HomeViewModel(this._repository) {
    _subscribeToGoals();
  }

  List<Goal> _goals = [];
  bool _isLoading = true;
  String? _errorMessage;
  StreamSubscription<List<Goal>>? _goalsSubscription;

  // Гетери для UI
  String get title => 'MYGOALS';
  List<Goal> get goals => _goals;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void _subscribeToGoals() {
    _isLoading = true;
    notifyListeners();

    // Слухаємо потік
    _goalsSubscription = _repository.getGoalsStream().listen(
          (updatedGoals) {
        // Цей код спрацьовує ЩОРАЗУ, коли в базі щось змінюється
        _goals = updatedGoals;
        _isLoading = false;
        notifyListeners(); // Оновлюємо UI
      },
      onError: (error) {
        print("Stream Error: $error");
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
    notifyListeners(); // Сповіщаємо UI: "Почалося завантаження"

    final result = await _repository.fetchGoals();

    _isLoading = false;

    if (result.isOk) {
      _goals = result.value!;
    } else {
      _errorMessage = result.error?.toString();
    }

    notifyListeners(); // Сповіщаємо UI: "Дані прийшли (або помилка)"
  }

  // Додавання
  Future<void> addGoal(Goal goal) async {
    // Оптимістичне оновлення (можна додати в список одразу, а потім відкотити якщо помилка)
    // Або чесний flow:
    final result = await _repository.addGoal(goal);

    if (result.isOk) {
      _goals.insert(0, goal); // Оновлюємо локальний список у VM
      notifyListeners();
    } else {
      // Обробити помилку (показати SnackBar тощо)
    }
  }

  // Логіка toggleSubGoalStatus переїхала сюди або у сам віджет, який викликає updateGoal
  Future<void> toggleSubGoal(String goalId, String subGoalId) async {
    // 1. Знаходимо ціль локально
    final goalIndex = _goals.indexWhere((g) => g.id == goalId);
    if (goalIndex == -1) return;

    var goal = _goals[goalIndex];

    // 2. Змінюємо стан підцілі (бажано, щоб Goal був immutable і мав метод copyWith, але припустимо мутабельність)
    final subGoal = goal.subGoals.firstWhere((sg) => sg.id == subGoalId);
    subGoal.isCompleted = !subGoal.isCompleted;

    notifyListeners(); // Миттєво оновлюємо UI (Optimistic UI)

    // 3. Відправляємо зміни в репозиторій
    final result = await _repository.updateGoal(goal);

    if (!result.isOk) {
      // Якщо помилка — відкочуємо зміни
      subGoal.isCompleted = !subGoal.isCompleted;
      notifyListeners();
      // Тут можна встановити повідомлення про помилку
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