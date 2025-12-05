import 'package:flutter/foundation.dart';
import '../../../utils/result.dart';

abstract class AuthRepository {

  Future<bool> get isAuthenticated;

  Future<Result<void>> login({required String email, required String password});
  Future<Result<void>> logout();
  Future<Result<void>> signup({required String email, required String password});

}