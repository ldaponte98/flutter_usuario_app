import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/domain/entities/user.dart';
import 'package:user_app/domain/repositories/user_repository.dart';
import 'package:user_app/domain/usecases/get_all_users_usecase.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late GetAllUsersUseCase useCase;
  late MockUserRepository mockRepository;

  setUp(() {
    mockRepository = MockUserRepository();
    useCase = GetAllUsersUseCase(repository: mockRepository);
  });

  group('GetAllUsersUseCase', () {
    final testUsers = [
      User(
        id: '1',
        firstName: 'John',
        lastName: 'Doe',
        birthDate: DateTime(1990, 1, 1),
      ),
      User(
        id: '2',
        firstName: 'Jane',
        lastName: 'Smith',
        birthDate: DateTime(1995, 5, 5),
      ),
    ];

    test('should get all users successfully', () async {
      // Arrange
      when(() => mockRepository.getAllUsers())
          .thenAnswer((_) async => testUsers);

      // Act
      final result = await useCase();

      // Assert
      expect(result, equals(testUsers));
      verify(() => mockRepository.getAllUsers()).called(1);
    });

    test('should throw exception when repository fails', () async {
      // Arrange
      when(() => mockRepository.getAllUsers())
          .thenThrow(Exception('Database error'));

      // Act & Assert
      expect(
        () => useCase(),
        throwsA(isA<Exception>()),
      );
    });
  });
}