import 'package:firebase_auth/firebase_auth.dart';
import 'package:logging/logging.dart';
import '../../../utils/result.dart';
import '../../services/shared_preferences_service.dart';
import 'auth_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthRepositoryFirebase extends AuthRepository {
  AuthRepositoryFirebase({
    required SharedPreferencesService sharedPreferencesService,
  }) : _sharedPreferencesService = sharedPreferencesService;

  final SharedPreferencesService _sharedPreferencesService;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final _log = Logger('AuthRepositoryFirebase');

  bool? _isAuthenticated;
  String? _authToken;

  Future<void> _fetch() async {
    final result = await _sharedPreferencesService.fetchToken();
    switch (result) {
      case Ok<String?>():
        _authToken = result.value;
        _isAuthenticated = result.value != null;
      case Err<String?>():
        _log.severe(
          'Failed to fetch Token',
          result.error,
        );
    }
  }

  @override
  Future<bool> get isAuthenticated async {
    if (_isAuthenticated != null) return _isAuthenticated!;
    await _fetch();
    return _isAuthenticated ?? false;
  }

  @override
  Future<Result<void>> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        return Result.error2('Не вдалося знайти користувача');
      }

      if (!user.emailVerified) {
        await _firebaseAuth.signOut();
        return Result.error2(
          'Будь ласка, підтвердіть електронну пошту перед входом.',
        );
      }

      final idToken = await user.getIdToken();
      await _sharedPreferencesService.saveToken(idToken);

      _isAuthenticated = true;
      _authToken = idToken;

      _log.info('User logged in successfully');

      return Result.ok(null);
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'Користувача не знайдено.';
          break;
        case 'wrong-password':
          message = 'Невірний пароль.';
          break;
        default:
          message = 'Помилка входу: ${e.message ?? 'Невідома помилка'}';
      }
      return Result.error2(message);
    } catch (e) {
      return Result.error2('Невідома помилка: $e');
    }
  }


  @override
  Future<Result<void>> signup({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        return Result.error2('Не вдалося створити користувача');
      }

      await user.sendEmailVerification();

      _isAuthenticated = false;
      _authToken = null;

      _log.info('Verification email sent to $email');

      return Result.error2('Verification-message send to your email ');

    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'email-already-in-use':
          message = 'Ця електронна пошта вже використовується.';
          break;
        case 'invalid-email':
          message = 'Некоректний формат електронної пошти.';
          break;
        case 'weak-password':
          message = 'Пароль занадто слабкий.';
          break;
        default:
          message = 'Помилка реєстрації: ${e.message ?? 'Невідома помилка'}';
      }
      return Result.error2(message);
    } catch (e) {
      _log.severe('Signup error: $e');
      return Result.error2('Невідома помилка: $e');
    }
  }

// В AuthRepositoryFirebase

  Future<void> _saveUserData(User user, String firstName, String lastName) async {
    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'user_id': user.uid,
      'first_name': firstName,
      'last_name': lastName,
      'email': user.email,
      'about_me': '', // Початкове значення
    });
  }
  @override
  Future<Result<void>> logout() async {
    try {
      await _firebaseAuth.signOut();
      final result = await _sharedPreferencesService.saveToken(null);
      _authToken = null;
      _isAuthenticated = false;
      _log.info('User logged out');
      return result;
    } catch (e) {
      _log.severe('Error during logout: $e');
      return Result.error2(e.toString());
    } finally {
      return Result.ok('Sucesfully logout');
    }
  }

}
