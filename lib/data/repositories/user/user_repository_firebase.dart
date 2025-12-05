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
      final currentUser = _firebaseAuth.currentUser;
      final uid = currentUser?.uid;

      if (uid == null) {
        return Result.error2(Exception("User not logged in"));
      }

      final docSnapshot = await _firestore.collection('users').doc(uid).get();

      if (docSnapshot.exists && docSnapshot.data() != null) {
        final data = docSnapshot.data()!;

        if (!data.containsKey('id')) data['id'] = uid;
        if (!data.containsKey('email')) data['email'] = currentUser?.email ?? '';

        try {
          return Result.ok(User.fromJson(data));
        } catch (e) {
          _log.severe("Error parsing user JSON: $e");
          return Result.ok(_getFallbackUser(currentUser!));
        }
      } else {
        _log.warning("User doc not found. Using Auth fallback.");
        return Result.ok(_getFallbackUser(currentUser!));
      }
    } catch (e) {
      _log.severe("Global error getting user: $e");
      return Result.error2(Exception("Failed to fetch user data"));
    }
  }


  User _getFallbackUser(auth.User authUser) {
    return User(
      id: authUser.uid,
      email: authUser.email ?? 'No Email',
      firstName: 'User', // Заглушка
      lastName: '',
      about: null,
      picture: null,
    );
  }

  @override
  Future<Result<void>> saveUser(User user) async {
    try {
      final uid = _currentUserId;
      if (uid == null) return Result.error2(Exception("User not logged in"));
      await _firestore.collection('users').doc(uid).set(user.toJson());
      return Result.ok(null);
    } catch (e) {
      return Result.error2(Exception("Failed to save user data"));
    }
  }
}