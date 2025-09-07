import '../entities/user.dart';

abstract class UserRepository {
  Future<User> createUser(User user);
  Future<User?> getUser(String id);
  Future<List<User>> getAllUsers();
  Future<void> updateUser(User user);
  Future<void> deleteUser(String id);
}