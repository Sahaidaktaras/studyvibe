import 'package:logging/logging.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth; // Для отримання UID

// Repositories
import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../data/repositories/user/user_repository.dart';

// Models
import '../../../../domain/models/user/user.dart';

// Utils
import '../../../../utils/command.dart';
import '../../../../utils/result.dart';

// Тип даних для реєстрації (щоб не плутатися в аргументах)
typedef SignupData = ({
String email,
String password,
String firstName,
String lastName
});

class SignupViewModel with ChangeNotifier {
  SignupViewModel({
    required AuthRepository authRepository,
    required UserRepository userRepository, // <--- 1. Інжектимо репозиторій користувача
  })  : _authRepository = authRepository,
        _userRepository = userRepository {
    // Ініціалізуємо команду
    signup = Command1<void, SignupData>(_signup);
  }

  final AuthRepository _authRepository;
  final UserRepository _userRepository; // <--- Поле для репо

  String get title => 'REGISTRATION';
  String get lastErrorMessage => _lastErrorMessage;
  final _log = Logger('SignupViewModel');
  String _lastErrorMessage = '';

  // Команда приймає структуру SignupData (email, pass, first, last)
  late Command1<void, SignupData> signup;

  Future<Result<void>> _signup(SignupData data) async {
    _log.info('Початок реєстрації для: ${data.email}');

    // КРОК 1: Реєстрація в Firebase Auth (Email + Password)
    final authResult = await _authRepository.signup(
      email: data.email,
      password: data.password,
    );

    // Якщо помилка на етапі Auth — повертаємо її
    if (authResult is Error) {
      // (Примітка: перевір, як у тебе називається клас помилки: Err чи Error, тут я використав узагальнено)
      _lastErrorMessage = (authResult as Error).toString();
      _log.warning('Auth failed: $_lastErrorMessage');
      notifyListeners();
      return authResult;
    }

    // КРОК 2: Збереження даних профілю в Firestore
    try {
      // Отримуємо UID щойно створеного користувача
      final uid = firebase_auth.FirebaseAuth.instance.currentUser?.uid;

      if (uid != null) {
        final newUser = User(
          id: uid,
          email: data.email,
          firstName: data.firstName,
          lastName: data.lastName,
          about: null,   // Поки пусті поля
          picture: null,
        );

        _log.info('Збереження профілю користувача в DB...');

        final dbResult = await _userRepository.saveUser(newUser);

        if (dbResult is Error) {
          _lastErrorMessage = "Акаунт створено, але не вдалося зберегти профіль.";
          _log.warning('DB save failed: ${(dbResult as Error)}');
          notifyListeners();
          return dbResult;
        }
      } else {
        _lastErrorMessage = "Не вдалося отримати UID користувача.";
        notifyListeners();
        return Result.error2(Exception("UID is null after signup"));
      }

    } catch (e) {
      _lastErrorMessage = e.toString();
      notifyListeners();
      return Result.error2(Exception(e.toString()));
    }

    // Якщо все добре
    _lastErrorMessage = '';
    return Result.ok(null);
  }
}