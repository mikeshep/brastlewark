import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/domain/repositories/gnome_repository.dart';
import 'package:brastlewark/features/home/domain/usecases/get_gnomes_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockGnomeRepository extends Mock implements GnomeRepository {}

void main() {
  late GetGnomesUseCase useCase;
  late MockGnomeRepository mockRepository;

  setUp(() {
    mockRepository = MockGnomeRepository();
    useCase = GetGnomesUseCase(mockRepository);
  });

  group('GetGnomesUseCase', () {
    const tGnomesList = [
      GnomeEntity(
        id: 1,
        name: 'Gnome 1',
        thumbnail: 'https://example.com/image1.jpg',
        age: 100,
        weight: 50.0,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith'],
        friends: ['Friend 1'],
      ),
      GnomeEntity(
        id: 2,
        name: 'Gnome 2',
        thumbnail: 'https://example.com/image2.jpg',
        age: 150,
        weight: 60.0,
        height: 130.0,
        hairColor: 'Black',
        professions: ['Cook'],
        friends: ['Friend 2'],
      ),
    ];

    test('should get gnomes from the repository', () async {
      // Arrange
      when(() => mockRepository.getGnomes()).thenAnswer((_) async => Right(tGnomesList));

      // Act
      final result = await useCase.call();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with gnomes, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes, equals(tGnomesList));
          expect(gnomes.length, 2);
        },
      );
      verify(() => mockRepository.getGnomes()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return empty list when repository returns empty', () async {
      // Arrange
      when(() => mockRepository.getGnomes()).thenAnswer((_) async => Right([]));

      // Act
      final result = await useCase.call();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with empty list, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes, isEmpty);
        },
      );
      verify(() => mockRepository.getGnomes()).called(1);
    });

    test('should propagate exception when repository throws', () async {
      // Arrange
      final exception = Exception('Failed to fetch gnomes');
      when(() => mockRepository.getGnomes()).thenThrow(exception);

      // Act & Assert
      expect(
        () => useCase.call(),
        throwsA(isA<Exception>()),
      );
      verify(() => mockRepository.getGnomes()).called(1);
    });

    test('should call repository only once per invocation', () async {
      // Arrange
      when(() => mockRepository.getGnomes()).thenAnswer((_) async => Right(tGnomesList));

      // Act
      await useCase.call();
      await useCase.call();

      // Assert
      verify(() => mockRepository.getGnomes()).called(2);
    });
  });
}
