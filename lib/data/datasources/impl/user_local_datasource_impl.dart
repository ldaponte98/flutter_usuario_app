// lib/data/datasources/user_local_datasource_impl.dart - ACTUALIZADO
import '../../../domain/entities/user.dart';
import '../../../domain/entities/address.dart';
import '../../models/user_model.dart';
import '../../models/address_model.dart';
import '../user_local_datasource.dart';

class UserLocalDataSourceImpl implements UserLocalDataSource {
  static List<UserModel> _users = [];
  static int _idCounter = 1;

  @override
  Future<void> createUser(User user) async {
    try {
      final userModel = UserModel.fromEntity(user).copyWith(
        id: _idCounter.toString(),
      );
      _users.add(userModel);
      _idCounter++;
      
      await Future.delayed(const Duration(milliseconds: 500));
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  @override
  Future<User?> getUser(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 200));
      
      final userModel = _users.firstWhere(
        (user) => user.id == id,
        orElse: () => throw Exception('User not found'),
      );
      
      return userModel.toEntity();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<User>> getAllUsers() async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      return _users.map((userModel) => userModel.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  @override
  Future<void> updateUser(User user) async {
    try {
      final index = _users.indexWhere((u) => u.id == user.id);
      if (index == -1) {
        throw Exception('User not found');
      }

      _users[index] = UserModel.fromEntity(user);
      await Future.delayed(const Duration(milliseconds: 400));
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  @override
  Future<void> deleteUser(String id) async {
    try {
      _users.removeWhere((user) => user.id == id);
      await Future.delayed(const Duration(milliseconds: 300));
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }
}