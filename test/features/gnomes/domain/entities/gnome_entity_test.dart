import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GnomeEntity', () {
    test('should create a valid GnomeEntity instance', () {
      // Arrange & Act
      const gnome = GnomeEntity(
        id: 1,
        name: 'Test Gnome',
        thumbnail: 'https://example.com/image.jpg',
        age: 100,
        weight: 50.5,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith', 'Cook'],
        friends: ['Friend 1', 'Friend 2'],
      );

      // Assert
      expect(gnome.id, 1);
      expect(gnome.name, 'Test Gnome');
      expect(gnome.thumbnail, 'https://example.com/image.jpg');
      expect(gnome.age, 100);
      expect(gnome.weight, 50.5);
      expect(gnome.height, 120.0);
      expect(gnome.hairColor, 'Brown');
      expect(gnome.professions, ['Blacksmith', 'Cook']);
      expect(gnome.friends, ['Friend 1', 'Friend 2']);
    });

    test('should support value equality based on all properties', () {
      // Arrange
      const gnome1 = GnomeEntity(
        id: 1,
        name: 'Test Gnome',
        thumbnail: 'https://example.com/image1.jpg',
        age: 100,
        weight: 50.5,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith'],
        friends: ['Friend 1'],
      );

      const gnome2 = GnomeEntity(
        id: 1,
        name: 'Test Gnome',
        thumbnail: 'https://example.com/image1.jpg',
        age: 100,
        weight: 50.5,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith'],
        friends: ['Friend 1'],
      );

      // Assert - Same properties, should be equal
      expect(gnome1, equals(gnome2));
      expect(gnome1.hashCode, equals(gnome2.hashCode));
    });

    test('should not be equal when age is different', () {
      // Arrange
      const gnome1 = GnomeEntity(
        id: 1,
        name: 'Test Gnome',
        thumbnail: 'https://example.com/image.jpg',
        age: 100,
        weight: 50.5,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith'],
        friends: ['Friend 1'],
      );

      const gnome2 = GnomeEntity(
        id: 1,
        name: 'Test Gnome',
        thumbnail: 'https://example.com/image.jpg',
        age: 150,
        weight: 50.5,
        height: 120.0,
        hairColor: 'Brown',
        professions: ['Blacksmith'],
        friends: ['Friend 1'],
      );

      // Assert - Different age, should not be equal
      expect(gnome1, isNot(equals(gnome2)));
    });
  });
}
