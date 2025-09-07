// lib/data/repositories/user_repository_impl.dart - ACTUALIZADO
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_local_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final UserLocalDataSource dataSource;

  UserRepositoryImpl({required this.dataSource});

  @override
  Future<User> createUser(User user) async {
    return await dataSource.createUser(user);
  }

  @override
  Future<User?> getUser(String id) async {
    return await dataSource.getUser(id);
  }

  @override
  Future<List<User>> getAllUsers() async {
    return await dataSource.getAllUsers();
  }

  @override
  Future<void> updateUser(User user) async {
    await dataSource.updateUser(user);
  }

  @override
  Future<void> deleteUser(String id) async {
    await dataSource.deleteUser(id);
  }
}