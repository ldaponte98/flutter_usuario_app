// lib/domain/usecases/get_user_usecase.dart
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetUserUseCase {
  final UserRepository repository;

  GetUserUseCase({required this.repository});

  Future<User?> call(String userId) async {
    if (userId.trim().isEmpty) {
      throw Exception('User ID is required');
    }
    
    return await repository.getUser(userId);
  }
}