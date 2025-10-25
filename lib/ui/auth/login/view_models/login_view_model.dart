import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../utils/command.dart';
import '../../../../utils/result.dart';

class LoginViewModel with ChangeNotifier {
  LoginViewModel({required AuthRepository authRepository})
      : _authRepository = authRepository {
    login = Command1<void, (String email, String password)>(_login);
  }

  String get title => 'LOGIN';
  String get lastErrorMessage => _lastErrorMessage;
  final AuthRepository _authRepository;
  final _log = Logger('LoginViewModel');
  late Command1<void, (String, String)> login;
  String _lastErrorMessage = '';


  Future<Result<void>> _login((String, String) credentials) async {
    final (email, password) = credentials;

    final result = await _authRepository.login(
      email: email,
      password: password,
    );

    if (result is Err<void>) {
      _lastErrorMessage = result.error.toString();
      _log.warning('Login failed: $lastErrorMessage');
      notifyListeners();
    } else {
      _lastErrorMessage = '';
    }

    return result;
  }
}

