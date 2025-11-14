import 'package:go_router/go_router.dart';

import '../../../../data/repositories/auth/auth_repository.dart';
import 'package:flutter/material.dart';
 //додати репозиторій в ініціалізаці, потім викликати функцію logout
 //

class SettingsViewModel with ChangeNotifier {
  SettingsViewModel({required AuthRepository authRepository})
      : _authRepository = authRepository {
  }
  final AuthRepository _authRepository;
  String get title => 'SETTINGS';

  String currentLanguage = 'ENG';
  String currentTheme = 'DARK';

  void logout(BuildContext context) async{
    final result = await _authRepository.logout();
    if(result.isOk){
    context.go('/login');
  }}

  }
