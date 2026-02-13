import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/domain/usecases/get_gnomes_usecase.dart';
import 'package:brastlewark/features/home/presentation/controllers/gnome_controller.dart';
import 'package:brastlewark/features/home/providers/gnomes_providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MockGetGnomesUseCase extends Mock implements GetGnomesUseCase {}

void main() {
  late MockGetGnomesUseCase mockGetGnomesUseCase;
  late ProviderContainer container;

  setUp(() {
    mockGetGnomesUseCase = MockGetGnomesUseCase();
  });

  tearDown(() {
    container.dispose();
  });

  group('GnomesController', () {
    final tGnomesList = [
      const GnomeEntity(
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
      const GnomeEntity(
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

    test('should load gnomes successfully on build', () async {
      // Arrange
      when(() => mockGetGnomesUseCase.call())
          .thenAnswer((_) async => Right(tGnomesList));

      container = ProviderContainer(
        overrides: [
          getGnomesUseCaseProvider.overrideWithValue(mockGetGnomesUseCase),
        ],
      );

      // Act
      await container.read(gnomesControllerProvider.future);

      // Assert
      final state = container.read(gnomesControllerProvider);
      expect(state.hasValue, isTrue);
      expect(state.value, tGnomesList);
      verify(() => mockGetGnomesUseCase.call()).called(1);
    });

    test('should call use case when loading gnomes', () async {
      // Arrange
      when(() => mockGetGnomesUseCase.call())
          .thenAnswer((_) async => Right(tGnomesList));

      container = ProviderContainer(
        overrides: [
          getGnomesUseCaseProvider.overrideWithValue(mockGetGnomesUseCase),
        ],
      );

      // Act
      await container.read(gnomesControllerProvider.future);

      // Assert
      verify(() => mockGetGnomesUseCase.call()).called(1);
    });

    test('should refresh gnomes successfully', () async {
      // Arrange
      when(() => mockGetGnomesUseCase.call())
          .thenAnswer((_) async => Right(tGnomesList));

      container = ProviderContainer(
        overrides: [
          getGnomesUseCaseProvider.overrideWithValue(mockGetGnomesUseCase),
        ],
      );

      final controller = container.read(gnomesControllerProvider.notifier);
      await container.read(gnomesControllerProvider.future);

      // Act
      await controller.refresh();
      container.pump();

      // Assert
      final state = container.read(gnomesControllerProvider);
      expect(state.hasValue, isTrue);
      expect(state.value, tGnomesList);
      verify(() => mockGetGnomesUseCase.call()).called(greaterThanOrEqualTo(2));
    });

    test('should handle error during refresh', () async {
      // Arrange
      when(() => mockGetGnomesUseCase.call())
          .thenAnswer((_) async => Right(tGnomesList));

      container = ProviderContainer(
        overrides: [
          getGnomesUseCaseProvider.overrideWithValue(mockGetGnomesUseCase),
        ],
      );

      final controller = container.read(gnomesControllerProvider.notifier);
      await container.read(gnomesControllerProvider.future);

      // Change mock to throw error
      when(() => mockGetGnomesUseCase.call())
          .thenThrow(Exception('Refresh failed'));

      // Act
      await controller.refresh();
      container.pump();

      // Assert
      final state = container.read(gnomesControllerProvider);
      expect(state.hasError, isTrue);
    });

    test('should retry loading gnomes successfully', () async {
      // Arrange
      when(() => mockGetGnomesUseCase.call())
          .thenAnswer((_) async => Right(tGnomesList));

      container = ProviderContainer(
        overrides: [
          getGnomesUseCaseProvider.overrideWithValue(mockGetGnomesUseCase),
        ],
      );

      final controller = container.read(gnomesControllerProvider.notifier);
      await container.read(gnomesControllerProvider.future);

      // Act
      await controller.retry();

      // Assert
      final state = container.read(gnomesControllerProvider);
      expect(state.hasValue, isTrue);
      expect(state.value, tGnomesList);
    });

    test('should show loading state during refresh', () async {
      // Arrange
      when(() => mockGetGnomesUseCase.call())
          .thenAnswer((_) async => Right(tGnomesList));

      container = ProviderContainer(
        overrides: [
          getGnomesUseCaseProvider.overrideWithValue(mockGetGnomesUseCase),
        ],
      );

      final controller = container.read(gnomesControllerProvider.notifier);
      await container.read(gnomesControllerProvider.future);

      // Act
      final refreshFuture = controller.refresh();
      container.pump();
      final state = container.read(gnomesControllerProvider);

      // Assert
      expect(state.isLoading, isTrue);
      await refreshFuture;
    });

    test('should return empty list when use case returns empty', () async {
      // Arrange
      when(() => mockGetGnomesUseCase.call()).thenAnswer((_) async => Right([]));

      container = ProviderContainer(
        overrides: [
          getGnomesUseCaseProvider.overrideWithValue(mockGetGnomesUseCase),
        ],
      );

      // Act
      await container.read(gnomesControllerProvider.future);

      // Assert
      final state = container.read(gnomesControllerProvider);
      expect(state.hasValue, isTrue);
      expect(state.value, isEmpty);
    });
  });
}
