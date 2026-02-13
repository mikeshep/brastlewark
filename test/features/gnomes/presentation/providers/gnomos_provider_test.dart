import 'dart:math';

import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/presentation/providers/gnomes_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  group('GnomeFilters', () {
    test('should create instance with default values', () {
      // Act
      const filters = GnomeFilters();

      // Assert
      expect(filters.hairColors, isEmpty);
      expect(filters.professions, isEmpty);
      expect(filters.ageMin, 0);
      expect(filters.ageMax, double.infinity);
      expect(filters.heightMin, 0.0);
      expect(filters.heightMax, double.infinity);
      expect(filters.weightMin, 0);
      expect(filters.weightMax, double.infinity);
    });

    test('should create instance with custom values', () {
      // Act
      final filters = GnomeFilters(
        hairColors: {'Brown', 'Black'},
        professions: {'Blacksmith'},
        ageMin: 50,
        ageMax: 200,
      );

      // Assert
      expect(filters.hairColors, {'Brown', 'Black'});
      expect(filters.professions, {'Blacksmith'});
      expect(filters.ageMin, 50);
      expect(filters.ageMax, 200);
    });

    test('copyWith should update only specified fields', () {
      // Arrange
      const original = GnomeFilters(ageMin: 50);

      // Act
      final updated = original.copyWith(ageMax: 300);

      // Assert
      expect(updated.ageMin, 50);
      expect(updated.ageMax, 300);
      expect(updated.heightMin, 0.0);
    });

    test('isActive should return false with default values', () {
      // Arrange
      const filters = GnomeFilters();

      // Assert
      expect(filters.isActive, isFalse);
    });

    test('isActive should return true when hair colors are set', () {
      // Arrange
      final filters = GnomeFilters(hairColors: {'Brown'});

      // Assert
      expect(filters.isActive, isTrue);
    });

    test('isActive should return true when professions are set', () {
      // Arrange
      final filters = GnomeFilters(professions: {'Blacksmith'});

      // Assert
      expect(filters.isActive, isTrue);
    });

    test('isActive should return true when age range is modified', () {
      // Arrange
      const filters = GnomeFilters(ageMin: 100);

      // Assert
      expect(filters.isActive, isTrue);
    });
  });

  group('FilterOptions', () {
    final tGnomes = [
      const GnomeEntity(
        id: 1,
        name: 'Gnome 1',
        thumbnail: 'https://example.com/image1.jpg',
        age: 100,
        weight: 50.0,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith', 'Cook'],
        friends: [],
      ),
      const GnomeEntity(
        id: 2,
        name: 'Gnome 2',
        thumbnail: 'https://example.com/image2.jpg',
        age: 200,
        weight: 80.0,
        height: 150.0,
        hairColor: 'Black',
        professions: ['Miner'],
        friends: [],
      ),
    ];

    test('should extract unique hair colors from gnomes', () {
      // Act
      final options = FilterOptions.fromGnomes(tGnomes);

      // Assert
      expect(options.availableHairColors, containsAll(['Black', 'Brown']));
    });

    test('should extract unique professions from gnomes', () {
      // Act
      final options = FilterOptions.fromGnomes(tGnomes);

      // Assert
      expect(
        options.availableProfessions,
        containsAll(['Blacksmith', 'Cook', 'Miner']),
      );
    });

    test('should calculate correct age range', () {
      // Act
      final options = FilterOptions.fromGnomes(tGnomes);

      // Assert
      expect(options.ageMin, 100);
      expect(options.ageMax, 200);
    });

    test('should calculate correct height range', () {
      // Act
      final options = FilterOptions.fromGnomes(tGnomes);

      // Assert
      expect(options.heightMin, 120.0);
      expect(options.heightMax, 150.0);
    });

    test('should calculate correct weight range', () {
      // Act
      final options = FilterOptions.fromGnomes(tGnomes);

      // Assert
      expect(options.weightMin, 50.0);
      expect(options.weightMax, 80.0);
    });

    test('should handle empty gnomes list', () {
      // Act
      final options = FilterOptions.fromGnomes([]);

      // Assert
      expect(options.availableHairColors, isEmpty);
      expect(options.availableProfessions, isEmpty);
      expect(options.ageMin, 0);
      expect(options.ageMax, 500);
    });
  });

  group('GnomesState', () {
    test('should create instance with default values', () {
      // Act
      const state = GnomesState();

      // Assert
      expect(state.filteredGnomos, isEmpty);
      expect(state.searchQuery, '');
      expect(state.filters, const GnomeFilters());
    });

    test('copyWith should update only specified fields', () {
      // Arrange
      const original = GnomesState(searchQuery: 'test');

      // Act
      final updated = original.copyWith(
        filters: const GnomeFilters(ageMin: 100),
      );

      // Assert
      expect(updated.searchQuery, 'test');
      expect(updated.filters.ageMin, 100);
    });
  });

  group('GnomesNotifier', () {
    final tGnomes = [
      const GnomeEntity(
        id: 1,
        name: 'Alice',
        thumbnail: '',
        age: 100,
        weight: 50.0,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith'],
        friends: [],
      ),
      const GnomeEntity(
        id: 2,
        name: 'Bob',
        thumbnail: '',
        age: 200,
        weight: 80.0,
        height: 150.0,
        hairColor: 'Black',
        professions: ['Cook'],
        friends: [],
      ),
    ];

    test('should set gnomes from controller', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);

      // Act
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos, tGnomes);
    });

    test('should filter by search query', () async {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).searchGnomos('Alice');

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.name, 'Alice');
    });

    test('should filter by search query case insensitive', () async {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).searchGnomos('alice');

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.name, 'Alice');
    });

    test('should return all gnomes when search query is empty', () async {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).searchGnomos('');

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 2);
    });

    test('should filter by hair color', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).applyFilters(GnomeFilters(hairColors: {'Brown'}));

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.hairColor, 'Brown');
    });

    test('should filter by professions', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).applyFilters(GnomeFilters(professions: {'Cook'}));

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.professions, contains('Cook'));
    });

    test('should filter by age range', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).applyFilters(const GnomeFilters(ageMin: 150, ageMax: 250));

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.age, 200);
    });

    test('should filter by height range', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).applyFilters(const GnomeFilters(heightMin: 130, heightMax: 160));

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.height, 150.0);
    });

    test('should filter by weight range', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);

      // Act
      container.read(gnomesProvider.notifier).applyFilters(const GnomeFilters(weightMin: 70, weightMax: 90));

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.weight, 80.0);
    });

    test('should reset filters', () {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);
      container.read(gnomesProvider.notifier).applyFilters(GnomeFilters(hairColors: {'Brown'}));
      container.read(gnomesProvider.notifier).searchGnomos('Alice');

      // Act
      container.read(gnomesProvider.notifier).resetFilters();

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 2);
      expect(notifier.searchQuery, '');
      expect(notifier.filters, const GnomeFilters());
    });

    test('should combine search and filters', () async {
      // Arrange
      final container = ProviderContainer();
      addTearDown(container.dispose);
      
      container.read(gnomesProvider.notifier).setGnomosFromController(tGnomes);
      container.read(gnomesProvider.notifier).applyFilters(GnomeFilters(hairColors: {'Brown', 'Black'}));

      // Act
      container.read(gnomesProvider.notifier).searchGnomos('Bob');

      // Assert
      final notifier = container.read(gnomesProvider);
      expect(notifier.filteredGnomos.length, 1);
      expect(notifier.filteredGnomos.first.name, 'Bob');
    });
  });
}
