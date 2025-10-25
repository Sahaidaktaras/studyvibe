import 'package:flutter/foundation.dart';

import '../../../utils/result.dart';

abstract class GoalsRepository extends ChangeNotifier {

  /// Perform add goal
  Future<Result<void>> addGoal();

  /// Perform delete goal
  // Future<Result<void>> funk

  /// Perform edit goal
  // Future<Result<void>> funk

}