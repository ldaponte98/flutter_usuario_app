// lib/domain/usecases/remove_address_usecase.dart
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class RemoveAddressUseCase {
  final UserRepository repository;

  RemoveAddressUseCase({required this.repository});

  Future<User> call({
    required String userId,
    required String addressId,
  }) async {
    final user = await repository.getUser(userId);
    if (user == null) {
      throw Exception('User not found');
    }

    final updatedAddresses = user.addresses
        .where((address) => address.id != addressId)
        .toList();

    final updatedUser = User(
      id: user.id,
      firstName: user.firstName,
      lastName: user.lastName,
      birthDate: user.birthDate,
      addresses: updatedAddresses,
    );

    await repository.updateUser(updatedUser);
    return updatedUser;
  }
}