import '../models/user_model.dart';
import '../models/user_role.dart';

abstract class UserRepository {
  Future<void> createUserProfile(UserModel user);

  Future<UserModel?> getUserProfile(String uid);

  Future<UserModel?> getUserAccess(String uid);

  Future<bool> isAccountActive(String uid);

  Future<UserRole?> getUserRole(String uid);
}
