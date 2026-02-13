import 'package:brastlewark/features/home/data/datasources/gnome_remote_data_source.dart';
import 'package:brastlewark/features/home/data/models/gnome_model.dart';
import 'package:brastlewark/features/home/data/repositories/gnome_repository_impl.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockGnomeRemoteDataSource extends Mock implements GnomeRemoteDataSource {}

void main() {
  late GnomeRepositoryImpl repository;
  late MockGnomeRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockGnomeRemoteDataSource();
    repository = GnomeRepositoryImpl(mockRemoteDataSource);
  });

  group('GnomeRepositoryImpl', () {
    final tGnomeModels = [
      const GnomeModel(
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
      const GnomeModel(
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

    test('should return list of GnomeEntity when data source call is successful',
        () async {
      // Arrange
      when(() => mockRemoteDataSource.getGnomes())
      .thenAnswer((_) async => Right(tGnomeModels));

      // Act
      final result = await repository.getGnomes();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with gnomes, got Left with failure: $failure'),
        (gnomes) {
          // Comparar contenido, no tipo exacto (GnomeModel es subclase de GnomeEntity)
          expect(gnomes.length, tGnomeModels.length);
          for (int i = 0; i < gnomes.length; i++) {
            expect(gnomes[i].id, tGnomeModels[i].id);
            expect(gnomes[i].name, tGnomeModels[i].name);
            expect(gnomes[i].age, tGnomeModels[i].age);
          }
        },
      );
      verify(() => mockRemoteDataSource.getGnomes()).called(1);
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return empty list when data source returns empty list',
        () async {
      // Arrange
      when(() => mockRemoteDataSource.getGnomes())
          .thenAnswer((_) async => Right([]));

      // Act
      final result = await repository.getGnomes();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with empty list, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes, isEmpty);
        },
      );
      verify(() => mockRemoteDataSource.getGnomes()).called(1);
    });

    test('should propagate exception when data source throws', () async {
      // Arrange
      final exception = Exception('Data source error');
      when(() => mockRemoteDataSource.getGnomes()).thenThrow(exception);

      // Act & Assert
      expect(
        () => repository.getGnomes(),
        throwsA(isA<Exception>()),
      );
      verify(() => mockRemoteDataSource.getGnomes()).called(1);
    });

    test('should forward the call to remote data source', () async {
      // Arrange
      when(() => mockRemoteDataSource.getGnomes())
          .thenAnswer((_) async => Right(tGnomeModels));

      // Act
      await repository.getGnomes();

      // Assert
      verify(() => mockRemoteDataSource.getGnomes()).called(1);
    });

    test('should return GnomeModel objects as GnomeEntity', () async {
      // Arrange
      when(() => mockRemoteDataSource.getGnomes())
          .thenAnswer((_) async => Right(tGnomeModels));

      // Act
      final result = await repository.getGnomes();

      // Assert
      result.fold((failure) {
        fail('Expected Right with gnomes, got Left with failure: $failure');
      }, (gnomes) {
        expect(gnomes[0], isA<GnomeEntity>());
        expect(gnomes[1], isA<GnomeEntity>());
        expect(gnomes[0].name, 'Gnome 1');
        expect(gnomes[1].name, 'Gnome 2');
      });
    });

    test('should call remote data source only once per invocation', () async {
      // Arrange
      when(() => mockRemoteDataSource.getGnomes())
          .thenAnswer((_) async => Right(tGnomeModels));

      // Act
      await repository.getGnomes();
      await repository.getGnomes();

      // Assert
      verify(() => mockRemoteDataSource.getGnomes()).called(2);
    });

    test('should maintain data integrity from data source to repository',
        () async {
      // Arrange
      when(() => mockRemoteDataSource.getGnomes())
          .thenAnswer((_) async => Right(tGnomeModels));

      // Act
      final result = await repository.getGnomes();

      // Assert
      result.fold((failure) {
        fail('Expected Right with gnomes, got Left with failure: $failure');
      }, (gnomes) { 
      expect(gnomes.length, tGnomeModels.length);
      for (var i = 0; i < gnomes.length; i++) {
        expect(gnomes[i].id, tGnomeModels[i].id);
        expect(gnomes[i].name, tGnomeModels[i].name);
        expect(gnomes[i].professions, tGnomeModels[i].professions);
        expect(gnomes[i].friends, tGnomeModels[i].friends);
      }});
    });
  });
}
