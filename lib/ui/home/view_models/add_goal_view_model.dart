// add_goal_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:uuid/uuid.dart';

import '../../../../data/repositories/goals/goals_repository.dart';
import '../../../../domain/models/goal/goal.dart';
import '../../../../domain/models/goal/sub_goal.dart';
import '../../../../utils/command.dart';
import '../../../../utils/result.dart';

class AddGoalViewModel extends ChangeNotifier {
  AddGoalViewModel({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository {
    addGoalCommand = Command2<void, String, String>(_addGoalAction);
  }

  final GoalsRepository _goalsRepository;
  final _log = Logger('AddGoalViewModel');
  final _uuid = const Uuid();

  // --- Стан ---
  DateTime? _deadline;
  final List<SubGoal> _subGoals = []; // Локальний список підцілей

  // --- Гетери ---
  DateTime? get deadline => _deadline;
  List<SubGoal> get subGoals => List.unmodifiable(_subGoals); // Захищаємо список від змін ззовні
  String get title => 'ADD GOAL';

  late final Command2<void, String, String> addGoalCommand;

  // --- Методи для Підцілей ---

  void addSubGoal(String title) {
    if (title.trim().isEmpty) return;

    final subGoal = SubGoal(
      id: _uuid.v4(),
      title: title,
      isCompleted: false,
    );
    _subGoals.add(subGoal);
    notifyListeners(); // Оновлюємо UI
  }

  void removeSubGoal(String id) {
    _subGoals.removeWhere((sg) => sg.id == id);
    notifyListeners();
  }

  void setDeadline(DateTime date) {
    _deadline = date;
    notifyListeners();
  }

  // --- Логіка збереження ---

  Future<Result<void>> _addGoalAction(String title, String description) async {
    if (title.isEmpty) {
      return Result.error2(Exception("Назва цілі не може бути порожньою."));
    }

    _log.info('Створення цілі з ${_subGoals.length} підцілями');

    final newGoal = Goal(
      id: _uuid.v4(),
      title: title,
      description: description,
      deadline: _deadline ?? DateTime.now().add(const Duration(days: 7)),
      isCompleted: false,
      subGoals: _subGoals, // <-- Передаємо список підцілей
    );

    return _goalsRepository.addGoal(newGoal);
  }

  Future<void> saveGoal(String title, String description) async {
    await addGoalCommand.execute(title, description);
  }
}