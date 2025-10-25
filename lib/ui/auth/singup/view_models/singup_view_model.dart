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
  final _log = Logger('SignupViewModel');
  late Command1<void, (String, String)> signup;

  Future<Result<void>> _signup((String, String) credentials) async {
    final (email, password) = credentials;
    final result = await _authRepository.signup(
      email: email,
      password: password,
    );
    if (result is Err<void>) {
      _log.warning('Signup failed! ${result.error}');
    }
    return result;
  }
}
