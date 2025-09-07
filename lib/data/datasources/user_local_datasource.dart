// lib/data/datasources/user_local_datasource.dart - ACTUALIZADO
import '../../domain/entities/user.dart';

abstract class UserLocalDataSource {
  Future<void> createUser(User user);
  Future<User?> getUser(String id);
  Future<List<User>> getAllUsers();
  Future<void> updateUser(User user); // ← NUEVO MÉTODO
  Future<void> deleteUser(String id);
}