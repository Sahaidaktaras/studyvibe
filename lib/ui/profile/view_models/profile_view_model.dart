import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import '../../../../data/repositories/user/user_repository.dart';
import '../../../../domain/models/user/user.dart';
import '../../../utils/result.dart';

class ProfileViewModel with ChangeNotifier {
  final UserRepository _userRepository;
  final _log = Logger('ProfileViewModel');

  ProfileViewModel({required UserRepository userRepository})
      : _userRepository = userRepository;

  String get title => 'PROFILE';

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get fullName => _user != null
      ? '${_user!.firstName} ${_user!.lastName}'
      : 'User Name';

  Future<void> loadUserProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _userRepository.getUser();

      if (result is Ok<User>) {
        _user = result.value;

        _log.info("User loaded: ${_user?.firstName}");
      } else if (result is Error) { // Або is Err
        _errorMessage = (result as Error).toString();
        _log.warning("Failed to load user: $_errorMessage");
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}