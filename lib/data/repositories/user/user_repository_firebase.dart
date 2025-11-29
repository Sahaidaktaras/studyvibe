import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:logging/logging.dart';
import '../../../domain/models/user/user.dart';
import '../../../utils/result.dart';
import 'user_repository.dart';

class UserRepositoryFirebase implements UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final auth.FirebaseAuth _firebaseAuth = auth.FirebaseAuth.instance;
  final _log = Logger('UserRepositoryFirebase');

  String? get _currentUserId => _firebaseAuth.currentUser?.uid;

  @override
  Future<Result<User>> getUser() async {
    try {
      final uid = _currentUserId;
      if (uid == null) {
        return Result.error2(Exception("User not logged in"));
      }

      final docSnapshot = await _firestore.collection('users').doc(uid).get();

      if (docSnapshot.exists && docSnapshot.data() != null) {

        final data = docSnapshot.data()!;
        if (!data.containsKey('id')) {
          data['id'] = uid;
        }

        return Result.ok(User.fromJson(data));
      } else {
        return Result.error2(Exception("User profile not found"));
      }
    } catch (e) {
      _log.severe("Error getting user: $e");
      return Result.error2(Exception("Failed to fetch user data"));
    }
  }

  @override
  Future<Result<void>> saveUser(User user) async {
    try {
      final uid = _currentUserId;
      if (uid == null) {
        return Result.error2(Exception("User not logged in"));
      }

      await _firestore.collection('users').doc(uid).set(user.toJson());

      return Result.ok(null);
    } catch (e) {
      _log.severe("Error saving user: $e");
      return Result.error2(Exception("Failed to save user data"));
    }
  }
}