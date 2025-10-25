import 'package:logging/logging.dart';
import '../../../../data/repositories/goals/goals_repository.dart';
import '../../../../utils/command.dart';

class AddGoalViewModel {
  AddGoalViewModel({required GoalsRepository goalsRepository})
      :_goalsRepository = goalsRepository {

  }

  final GoalsRepository _goalsRepository;

  String get title => 'ADD GOAL';
  final _log = Logger('AddGoalViewModel');

}