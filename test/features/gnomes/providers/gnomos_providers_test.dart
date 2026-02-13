import 'package:brastlewark/core/error/failures.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/domain/repositories/gnome_repository.dart';
import 'package:brastlewark/features/home/domain/usecases/get_gnomes_usecase.dart';
import 'package:brastlewark/features/home/providers/gnomes_providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

/// Fake repository for testing provider overrides
class FakeGnomeRepository implements GnomeRepository {
  final List<GnomeEntity> _gnomes;

  FakeGnomeRepository(this._gnomes);

  @override
  Future<Either<Failure, List<GnomeEntity>>> getGnomes() async {
    return Right(_gnomes);
  }
}

void main() {
  group('Gnomes Providers', () {
    test('Provider graph resolves correctly', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);

      // Act
      final useCase = container.read(getGnomesUseCaseProvider);

      // Assert
      expect(useCase, isA<GetGnomesUseCase>());
    });

    test('UseCase works with overridden repository', () async {
      // Arrange
      final fakeGnomes = <GnomeEntity>[
        const GnomeEntity(
          id: 1,
          name: 'Test Gnome',
          thumbnail: 'http://example.com/test.jpg',
          age: 100,
          weight: 50.0,
          height: 120.0,
          hairColor: 'Brown',
          professions: ['Farmer'],
          friends: [],
        ),
      ];

      final container = ProviderContainer(
        overrides: [
          gnomeRepositoryProvider.overrideWithValue(
            FakeGnomeRepository(fakeGnomes),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Act
      final useCase = container.read(getGnomesUseCaseProvider);
      final result = await useCase();

      // Assert
      result.fold(
        (failure) => fail('Expected success but got failure: $failure'),
        (gnomes) {
          expect(gnomes, fakeGnomes);
          expect(gnomes.length, 1);
          expect(gnomes.first.name, 'Test Gnome');
        },
      );
    });

    test('UseCase returns empty list with overridden empty repository',
        () async {
      // Arrange
      final container = ProviderContainer(
        overrides: [
          gnomeRepositoryProvider.overrideWithValue(
            FakeGnomeRepository([]),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Act
      final useCase = container.read(getGnomesUseCaseProvider);
      final result = await useCase();

      // Assert
      result.fold(
        (failure) => fail('Expected success but got failure: $failure'),
        (gnomes) {
          expect(gnomes, isEmpty);
        },
      );
    });

    test('Multiple containers can have different overrides', () async {
      // Arrange
      final gnomesA = <GnomeEntity>[
        const GnomeEntity(
          id: 1,
          name: 'Gnome A',
          thumbnail: 'http://example.com/a.jpg',
          age: 100,
          weight: 50.0,
          height: 120.0,
          hairColor: 'Brown',
          professions: [],
          friends: [],
        ),
      ];

      final gnomesB = <GnomeEntity>[
        const GnomeEntity(
          id: 2,
          name: 'Gnome B',
          thumbnail: 'http://example.com/b.jpg',
          age: 200,
          weight: 60.0,
          height: 130.0,
          hairColor: 'Red',
          professions: [],
          friends: [],
        ),
      ];

      final containerA = ProviderContainer(
        overrides: [
          gnomeRepositoryProvider.overrideWithValue(
            FakeGnomeRepository(gnomesA),
          ),
        ],
      );

      final containerB = ProviderContainer(
        overrides: [
          gnomeRepositoryProvider.overrideWithValue(
            FakeGnomeRepository(gnomesB),
          ),
        ],
      );

      addTearDown(() {
        containerA.dispose();
        containerB.dispose();
      });

      // Act
      final useCaseA = containerA.read(getGnomesUseCaseProvider);
      final useCaseB = containerB.read(getGnomesUseCaseProvider);

      final resultA = await useCaseA();
      final resultB = await useCaseB();

      // Assert
      resultA.fold(
        (failure) => fail('Expected success but got failure: $failure'),
        (gnomes) {
          expect(gnomes, gnomesA);
          expect(gnomes.length, 1);
          expect(gnomes.first.name, 'Gnome A');
          resultB.fold(
            (failure) => fail('Expected success but got failure: $failure'),
            (gnomes) {
              expect(gnomes, gnomesB);
              expect(gnomes.length, 1);
              expect(gnomes.first.name, 'Gnome B');
            },
          );
        },
      );
    });
  });
}
