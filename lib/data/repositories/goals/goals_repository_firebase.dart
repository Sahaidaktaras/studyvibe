import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../domain/models/goal/goal.dart';
import '../../../utils/result.dart';
import 'goals_repository.dart';

class GoalsRepositoryFirebase implements GoalsRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _currentUserId => _auth.currentUser?.uid;

  @override
  Future<Result<List<Goal>>> fetchGoals() async {
    try {
      if (_currentUserId == null) {
        return Result.error2(Exception("Користувач не авторизований"));
      }

      // Робимо запит до колекції 'goals', де поле 'user_id' == поточному юзеру
      final querySnapshot = await _firestore
          .collection('goals')
          .where('user_id', isEqualTo: _currentUserId)
          .get();

      final goals = querySnapshot.docs.map((doc) {
        return Goal.fromMap(doc.data(), doc.id);
      }).toList();

      return Result.ok(goals);
    } catch (e) {
      return Result.error2(Exception("Помилка завантаження з Firebase: $e"));
    }
  }

  @override
  Future<Result<void>> addGoal(Goal goal) async {
    try {
      if (_currentUserId == null) return Result.error2(Exception("No user"));

      final goalWithUser = Goal(
        id: goal.id,
        title: goal.title,
        description: goal.description,
        deadline: goal.deadline,
        isCompleted: goal.isCompleted,
        subGoals: goal.subGoals,
        userId: _currentUserId,
      );

      await _firestore
          .collection('goals')
          .doc(goal.id)
          .set(goalWithUser.toMap());

      return Result.ok(null);
    } catch (e) {
      return Result.error2(e);
    }
  }

  @override
  Future<Result<void>> updateGoal(Goal goal) async {
    try {
      await _firestore.collection('goals').doc(goal.id).update(goal.toMap());
      return Result.ok(null);
    } catch (e) {
      return Result.error2(e);
    }
  }

  @override
  Future<Result<void>> deleteGoal(String goalId) async {
    try {
      await _firestore.collection('goals').doc(goalId).delete();
      return Result.ok(null);
    } catch (e) {
      return Result.error2(e);
    }
  }
  @override
  Stream<List<Goal>> getGoalsStream() {
    final uid = _auth.currentUser?.uid;


    if (uid == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('goals')
        .where('user_id', isEqualTo: uid)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Goal.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }
}