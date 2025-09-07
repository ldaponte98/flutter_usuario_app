// lib/domain/usecases/add_address_usecase.dart
import '../entities/user.dart';
import '../entities/address.dart';
import '../repositories/user_repository.dart';

class AddAddressUseCase {
  final UserRepository repository;

  AddAddressUseCase({required this.repository});

  Future<User> call({
    required String userId,
    required Address address,
  }) async {
    if (address.country.trim().isEmpty) {
      throw Exception('Country is required');
    }
    if (address.state.trim().isEmpty) {
      throw Exception('State is required');
    }
    if (address.city.trim().isEmpty) {
      throw Exception('City is required');
    }
    if (address.physicalAddress.trim().isEmpty) {
      throw Exception('Physical address is required');
    }

    // Obtener usuario actual
    final user = await repository.getUser(userId);
    if (user == null) {
      throw Exception('User not found');
    }

    // Agregar nueva dirección
    final updatedAddresses = List<Address>.from(user.addresses)..add(address);
    final updatedUser = User(
      id: user.id,
      firstName: user.firstName,
      lastName: user.lastName,
      birthDate: user.birthDate,
      addresses: updatedAddresses,
    );

    // Actualizar usuario
    await repository.updateUser(updatedUser);
    
    return updatedUser;
  }
}