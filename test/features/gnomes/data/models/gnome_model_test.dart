import 'dart:convert';
import 'package:brastlewark/features/home/data/models/gnome_model.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GnomeModel', () {
    const tGnomeModel = GnomeModel(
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

    test('should be a subclass of GnomeEntity', () {
      expect(tGnomeModel, isA<GnomeEntity>());
    });

    group('fromJson', () {
      test('should return a valid model from JSON', () {
        // Arrange
        final Map<String, dynamic> jsonMap = {
          'id': 1,
          'name': 'Test Gnome',
          'thumbnail': 'https://example.com/image.jpg',
          'age': 100,
          'weight': 50.5,
          'height': 120.0,
          'hair_color': 'Brown',
          'professions': ['Blacksmith', 'Cook'],
          'friends': ['Friend 1', 'Friend 2'],
        };

        // Act
        final result = GnomeModel.fromJson(jsonMap);

        // Assert
        expect(result, equals(tGnomeModel));
      });

      test('should handle integer weight and height', () {
        // Arrange
        final Map<String, dynamic> jsonMap = {
          'id': 1,
          'name': 'Test Gnome',
          'thumbnail': 'https://example.com/image.jpg',
          'age': 100,
          'weight': 50,
          'height': 120,
          'hair_color': 'Brown',
          'professions': ['Blacksmith'],
          'friends': ['Friend 1'],
        };

        // Act
        final result = GnomeModel.fromJson(jsonMap);

        // Assert
        expect(result.weight, 50.0);
        expect(result.height, 120.0);
      });

      test('should use "Unknown" as default hair_color when null', () {
        // Arrange
        final Map<String, dynamic> jsonMap = {
          'id': 1,
          'name': 'Test Gnome',
          'thumbnail': 'https://example.com/image.jpg',
          'age': 100,
          'weight': 50.5,
          'height': 120.0,
          'professions': ['Blacksmith'],
          'friends': ['Friend 1'],
        };

        // Act
        final result = GnomeModel.fromJson(jsonMap);

        // Assert
        expect(result.hairColor, 'Unknown');
      });

      test('should handle empty professions array', () {
        // Arrange
        final Map<String, dynamic> jsonMap = {
          'id': 1,
          'name': 'Test Gnome',
          'thumbnail': 'https://example.com/image.jpg',
          'age': 100,
          'weight': 50.5,
          'height': 120.0,
          'hair_color': 'Brown',
          'professions': [],
          'friends': ['Friend 1'],
        };

        // Act
        final result = GnomeModel.fromJson(jsonMap);

        // Assert
        expect(result.professions, isEmpty);
      });

      test('should handle null professions by using empty list', () {
        // Arrange
        final Map<String, dynamic> jsonMap = {
          'id': 1,
          'name': 'Test Gnome',
          'thumbnail': 'https://example.com/image.jpg',
          'age': 100,
          'weight': 50.5,
          'height': 120.0,
          'hair_color': 'Brown',
          'friends': ['Friend 1'],
        };

        // Act
        final result = GnomeModel.fromJson(jsonMap);

        // Assert
        expect(result.professions, isEmpty);
      });

      test('should handle null friends by using empty list', () {
        // Arrange
        final Map<String, dynamic> jsonMap = {
          'id': 1,
          'name': 'Test Gnome',
          'thumbnail': 'https://example.com/image.jpg',
          'age': 100,
          'weight': 50.5,
          'height': 120.0,
          'hair_color': 'Brown',
          'professions': ['Blacksmith'],
        };

        // Act
        final result = GnomeModel.fromJson(jsonMap);

        // Assert
        expect(result.friends, isEmpty);
      });
    });

    group('toJson', () {
      test('should return a JSON map containing proper data', () {
        // Arrange
        const expectedJson = {
          'id': 1,
          'name': 'Test Gnome',
          'thumbnail': 'https://example.com/image.jpg',
          'age': 100,
          'weight': 50.5,
          'height': 120.0,
          'hair_color': 'Brown',
          'professions': ['Blacksmith', 'Cook'],
          'friends': ['Friend 1', 'Friend 2'],
        };

        // Act
        final result = tGnomeModel.toJson();

        // Assert
        expect(result, equals(expectedJson));
      });

      test('should be able to convert to JSON and back', () {
        // Act
        final json = tGnomeModel.toJson();
        final result = GnomeModel.fromJson(json);

        // Assert
        expect(result, equals(tGnomeModel));
      });

      test('should handle empty lists in JSON conversion', () {
        // Arrange
        const modelWithEmptyLists = GnomeModel(
          id: 1,
          name: 'Test Gnome',
          thumbnail: 'https://example.com/image.jpg',
          age: 100,
          weight: 50.5,
          height: 120.0,
          hairColor: 'Brown',
          professions: [],
          friends: [],
        );

        // Act
        final json = modelWithEmptyLists.toJson();
        final result = GnomeModel.fromJson(json);

        // Assert
        expect(result.professions, isEmpty);
        expect(result.friends, isEmpty);
        expect(result, equals(modelWithEmptyLists));
      });
    });

    group('JSON serialization/deserialization', () {
      test('should maintain data integrity through full JSON cycle', () {
        // Arrange
        final originalModel = tGnomeModel;

        // Act - Convert to JSON string and back
        final jsonString = jsonEncode(originalModel.toJson());
        final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
        final deserializedModel = GnomeModel.fromJson(jsonMap);

        // Assert
        expect(deserializedModel, equals(originalModel));
        expect(deserializedModel.id, originalModel.id);
        expect(deserializedModel.name, originalModel.name);
        expect(deserializedModel.professions, originalModel.professions);
        expect(deserializedModel.friends, originalModel.friends);
      });
    });
  });
}
