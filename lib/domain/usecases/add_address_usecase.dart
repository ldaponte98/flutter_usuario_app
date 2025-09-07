// lib/domain/usecases/add_address_usecase.dart - ACTUALIZADO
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
    // Validaciones de la dirección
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
      throw Exception('User with ID $userId not found');
    }

    // Crear dirección con ID único si no lo tiene
    final addressWithId = address.id != null 
        ? address 
        : Address(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            country: address.country,
            state: address.state,
            city: address.city,
            physicalAddress: address.physicalAddress,
          );

    // Agregar nueva dirección
    final updatedAddresses = List<Address>.from(user.addresses)..add(addressWithId);
    
    final updatedUser = User(
      id: user.id,
      firstName: user.firstName,
      lastName: user.lastName,
      birthDate: user.birthDate,
      addresses: updatedAddresses,
    );

    // Actualizar usuario en el repository
    await repository.updateUser(updatedUser);
    
    return updatedUser;
  }
}