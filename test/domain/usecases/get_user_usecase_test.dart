import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/domain/entities/user.dart';
import 'package:user_app/domain/repositories/user_repository.dart';
import 'package:user_app/domain/usecases/get_user_usecase.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late GetUserUseCase useCase;
  late MockUserRepository mockRepository;

  setUp(() {
    mockRepository = MockUserRepository();
    useCase = GetUserUseCase(repository: mockRepository);
  });

  group('GetUserUseCase', () {
    final testUser = User(
      id: '1',
      firstName: 'John',
      lastName: 'Doe',
      birthDate: DateTime(1990, 1, 1),
    );

    test('should get user successfully when exists', () async {
      // Arrange
      when(() => mockRepository.getUser(any()))
          .thenAnswer((_) async => testUser);

      // Act
      final result = await useCase('1');

      // Assert
      expect(result, equals(testUser));
      verify(() => mockRepository.getUser('1')).called(1);
    });

    test('should return null when user does not exist', () async {
      // Arrange
      when(() => mockRepository.getUser(any()))
          .thenAnswer((_) async => null);

      // Act
      final result = await useCase('999');

      // Assert
      expect(result, isNull);
    });

    test('should throw exception when userId is empty', () async {
      // Act & Assert
      expect(
        () => useCase('  '),
        throwsA(isA<Exception>()),
      );
    });
  });
}