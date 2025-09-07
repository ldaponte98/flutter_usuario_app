import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/domain/entities/user.dart';
import 'package:user_app/domain/entities/address.dart';
import 'package:user_app/domain/repositories/user_repository.dart';
import 'package:user_app/domain/usecases/add_address_usecase.dart';

class MockUserRepository extends Mock implements UserRepository {}

// Fake classes for entities
class FakeUser extends Fake implements User {}
class FakeAddress extends Fake implements Address {}

void main() {
  late AddAddressUseCase useCase;
  late MockUserRepository mockRepository;

  // Register fallback values for all custom types used with any()
  setUpAll(() {
    registerFallbackValue(FakeUser());
    registerFallbackValue(FakeAddress());
  });

  setUp(() {
    mockRepository = MockUserRepository();
    useCase = AddAddressUseCase(repository: mockRepository);
  });

  group('AddAddressUseCase', () {
    final testAddress = Address(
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
      addresses: []
    );

    test('should add address successfully when data is valid', () async {
      // Arrange
      when(() => mockRepository.getUser(any()))
          .thenAnswer((_) async => testUser);
      when(() => mockRepository.updateUser(any()))
          .thenAnswer((_) async => testUser);

      // Act
      final result = await useCase(
        userId: testUser.id!,
        address: testAddress,
      );

      // Assert
      verify(() => mockRepository.getUser(testUser.id!)).called(1);
      verify(() => mockRepository.updateUser(any())).called(1);
      expect(result.addresses.length, 1);
      expect(result.addresses.first.country, testAddress.country);
    });

    test('should throw exception when user is not found', () async {
      // Arrange
      when(() => mockRepository.getUser(any()))
          .thenAnswer((_) async => null);

      // Act & Assert
      expect(
        () => useCase(userId: 'invalid_id', address: testAddress),
        throwsA(isA<Exception>()),
      );
    });

    test('should throw exception when country is empty', () async {
      // Arrange
      final invalidAddress = Address(
        country: '',
        state: 'California',
        city: 'Los Angeles',
        physicalAddress: '123 Main St'
      );

      // Act & Assert
      expect(
        () => useCase(userId: testUser.id!, address: invalidAddress),
        throwsA(isA<Exception>()),
      );
    });
  });
}