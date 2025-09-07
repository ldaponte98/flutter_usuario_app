// lib/domain/usecases/create_user_usecase.dart - ACTUALIZADO
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class CreateUserUseCase {
  final UserRepository repository;

  CreateUserUseCase({required this.repository});

  Future<User> call(User user) async {
    // Validaciones
    if (user.firstName.trim().isEmpty) {
      throw Exception('First name is required');
    }
    if (user.lastName.trim().isEmpty) {
      throw Exception('Last name is required');
    }
    // Crear usuario (el datasource se encarga de generar el ID si no existe)
    final userWithId = await repository.createUser(user);    
    return userWithId;
  }
}