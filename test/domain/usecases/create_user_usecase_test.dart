// test/domain/usecases/create_user_usecase_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/domain/entities/user.dart';
import 'package:user_app/domain/repositories/user_repository.dart';
import 'package:user_app/domain/usecases/create_user_usecase.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late CreateUserUseCase useCase;
  late MockUserRepository mockRepository;

  setUp(() {
    mockRepository = MockUserRepository();
    useCase = CreateUserUseCase(repository: mockRepository);
  });

  group('CreateUserUseCase', () {
    final testUser = User(
      firstName: 'John',
      lastName: 'Doe',
      birthDate: DateTime(1990, 1, 1),
    );

    test('should create user successfully when data is valid', () async {
      // Arrange
      when(() => mockRepository.createUser(any()))
          .thenAnswer((_) async {});

      // Act
      await useCase(testUser);

      // Assert
      verify(() => mockRepository.createUser(testUser)).called(1);
    });

    test('should throw exception when first name is empty', () async {
      // Arrange
      final invalidUser = User(
        firstName: '',
        lastName: 'Doe',
        birthDate: DateTime(1990, 1, 1),
      );

      // Act & Assert
      expect(
        () => useCase(invalidUser),
        throwsA(isA<Exception>()),
      );
    });
  });
}