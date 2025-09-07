import '../entities/user.dart';
import '../repositories/user_repository.dart';

class CreateUserUseCase {
  final UserRepository repository;

  CreateUserUseCase({required this.repository});

  Future<void> call(User user) async {
    if (user.firstName.trim().isEmpty) {
      throw Exception('First name is required');
    }
    if (user.lastName.trim().isEmpty) {
      throw Exception('Last name is required');
    }
    
    await repository.createUser(user);
  }
}