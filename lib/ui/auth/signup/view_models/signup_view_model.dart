import 'package:logging/logging.dart';
import 'package:flutter/material.dart';
import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../utils/command.dart';
import '../../../../utils/result.dart';

class SignupViewModel with ChangeNotifier {
  SignupViewModel({required AuthRepository authRepository})
      : _authRepository = authRepository {
    signup = Command1<void, (String, String)>(_signup);
  }

  final AuthRepository _authRepository;
  String get title => 'REGISTRATION';
  String get lastErrorMessage => _lastErrorMessage;
  final _log = Logger('SignupViewModel');
  String _lastErrorMessage = '';
  late Command1<void, (String, String)> signup;

  Future<Result<void>> _signup((String, String) credentials) async {
    final (email, password) = credentials;
    final result = await _authRepository.signup(
      email: email,
      password: password,
    );
    if (result is Err<void>) {
      _lastErrorMessage = result.error.toString();
      _log.warning('$lastErrorMessage');
      notifyListeners();
    } else {
      _lastErrorMessage = '';
    }
    return result;
  }
}
