import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/domain/entities/user.dart';
import 'package:user_app/domain/entities/address.dart';
import 'package:user_app/domain/repositories/user_repository.dart';
import 'package:user_app/domain/usecases/remove_address_usecase.dart';

class MockUserRepository extends Mock implements UserRepository {}

// Fake classes for entities
class FakeUser extends Fake implements User {}
class FakeAddress extends Fake implements Address {}

void main() {
  late RemoveAddressUseCase useCase;
  late MockUserRepository mockRepository;

  // Register fallback values for all custom types used with any()
  setUpAll(() {
    registerFallbackValue(FakeUser());
    registerFallbackValue(FakeAddress());
  });

  setUp(() {
    mockRepository = MockUserRepository();
    useCase = RemoveAddressUseCase(repository: mockRepository);
  });

  group('RemoveAddressUseCase', () {
    final testAddress = Address(
      id: '123',
      country: 'USA',
      state: 'California',
      city: 'Los Angeles',
      physicalAddress: '123 Main St'
    );

    final testUser = User(
      id: '1',
      firstName: 'John',
      lastName: 'Doe',
      birthDate: DateTime(1990, 1, 1),
      addresses: [testAddress],
    );

    test('should remove address successfully', () async {
      // Arrange
      when(() => mockRepository.getUser(any()))
          .thenAnswer((_) async => testUser);
      when(() => mockRepository.updateUser(any()))
          .thenAnswer((_) async => testUser);

      // Act
      final result = await useCase(
        userId: testUser.id!,
        addressId: testAddress.id!,
      );

      // Assert
      verify(() => mockRepository.getUser(testUser.id!)).called(1);
      verify(() => mockRepository.updateUser(any())).called(1);
      expect(result.addresses.isEmpty, true);
    });

    test('should throw exception when user not found', () async {
      // Arrange
      when(() => mockRepository.getUser(any()))
          .thenAnswer((_) async => null);

      // Act & Assert
      expect(
        () => useCase(userId: 'invalid_id', addressId: '123'),
        throwsA(isA<Exception>()),
      );
    });

    test('should return user with unchanged addresses when address id not found', () async {
      // Arrange
      when(() => mockRepository.getUser(any()))
          .thenAnswer((_) async => testUser);
      when(() => mockRepository.updateUser(any()))
          .thenAnswer((_) async => testUser);

      // Act
      final result = await useCase(
        userId: testUser.id!,
        addressId: 'non_existent_id',
      );

      // Assert
      expect(result.addresses.length, equals(1));
      expect(result.addresses.first.id, equals(testAddress.id));
    });
  });
}