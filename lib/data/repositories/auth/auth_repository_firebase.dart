import 'package:firebase_auth/firebase_auth.dart';
import 'package:logging/logging.dart';
import '../../../utils/result.dart';
import '../../services/shared_preferences_service.dart';
import 'auth_repository.dart';

class AuthRepositoryFirebase extends AuthRepository {
  AuthRepositoryFirebase({
    required SharedPreferencesService sharedPreferencesService,
  }) : _sharedPreferencesService = sharedPreferencesService;

  final SharedPreferencesService _sharedPreferencesService;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final _log = Logger('AuthRepositoryFirebase');

  bool? _isAuthenticated;
  String? _authToken;

  /// Fetch token from shared preferences
  Future<void> _fetch() async {
    final result = await _sharedPreferencesService.fetchToken();
    switch (result) {
      case Ok<String?>():
        _authToken = result.value;
        _isAuthenticated = result.value != null;
      case Err<String?>():
        _log.severe(
          'Failed to fetch Token from SharedPreferences',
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
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return Result.ok(null);
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case 'user-not-found':
          message = 'There is no user with this email address.';
          break;
        case 'wrong-password':
          message = 'Incorrect password. Please try again.';
          break;
        case 'invalid-email':
          message = 'Invalid email format.';
          break;
        case 'user-disabled':
          message = 'This account has been deactivated.';
          break;
        default:
          message = 'Login error. Please try again later.';
      }

      return Result.error2(message);
    } catch (e) {
      return Result.error2('Unknown error: $e');
    }
  }
  @override
  Future<Result<void>> signup({required String email, required String password}) async{
    try {
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      _isAuthenticated = true;
      final idToken = await _firebaseAuth.currentUser?.getIdToken();
      if (idToken != null) {
        await _sharedPreferencesService.saveToken(idToken);
      }
      _log.info('User registered successfully');
      return Result.ok(null);
    } on FirebaseAuthException catch (e) {
      _log.warning('Firebase signup error: ${e.message}');
      return Result.error2(e.message ?? 'Unknown Firebase error');
    } finally {
      notifyListeners();
    }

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
      notifyListeners();
    }
  }



}
