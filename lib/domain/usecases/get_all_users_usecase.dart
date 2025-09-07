// lib/domain/usecases/get_all_users_usecase.dart
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetAllUsersUseCase {
  final UserRepository repository;

  GetAllUsersUseCase({required this.repository});

  Future<List<User>> call() async {
    try {
      final users = await repository.getAllUsers();
      return users;
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }
}