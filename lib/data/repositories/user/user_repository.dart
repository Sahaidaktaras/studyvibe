import '../../../domain/models/user/user.dart';
import '../../../utils/result.dart';

abstract class UserRepository {
  Future<Result<User>> getUser();
  Future<Result<void>> saveUser(User user);
}