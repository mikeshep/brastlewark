import 'package:brastlewark/features/home/data/datasources/gnome_remote_data_source.dart';
import 'package:brastlewark/features/home/data/models/gnome_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:brastlewark/core/network/api_client.dart';
import 'package:brastlewark/core/error/failures.dart';

class MockApiClient extends Mock implements ApiClient {}

void main() {
  late GnomeRemoteDataSourceImpl dataSource;
  late MockApiClient mockApiClient;

  setUp(() {
    mockApiClient = MockApiClient();
    dataSource = GnomeRemoteDataSourceImpl(mockApiClient);
  });

  group('GnomeRemoteDataSource', () {
    const tUrl = '/rrafols/mobile_test/master/data.json';

    final tJsonResponse = {
      'Brastlewark': [
        {
          'id': 1,
          'name': 'Gnome 1',
          'thumbnail': 'https://example.com/image1.jpg',
          'age': 100,
          'weight': 50.0,
          'height': 120.0,
          'hair_color': 'Brown',
          'professions': ['Blacksmith'],
          'friends': ['Friend 1'],
        },
        {
          'id': 2,
          'name': 'Gnome 2',
          'thumbnail': 'https://example.com/image2.jpg',
          'age': 150,
          'weight': 60.0,
          'height': 130.0,
          'hair_color': 'Black',
          'professions': ['Cook'],
          'friends': ['Friend 2'],
        },
      ],
    };

    final tExpectedModels = [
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

    test('should return list of GnomeModel when API call is successful',
        () async {
      // Arrange
      when(() => mockApiClient.get(tUrl))
          .thenAnswer((_) async => Right(tJsonResponse));

      // Act
      final result = await dataSource.getGnomes();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with gnomes, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes, equals(tExpectedModels));
          expect(gnomes.length, 2);
        },
      );
      verify(() => mockApiClient.get(tUrl)).called(1);
    });

    test('should parse JSON response correctly when received as Map',
        () async {
      // Arrange
      when(() => mockApiClient.get(tUrl))
          .thenAnswer((_) async => Right(tJsonResponse));

      // Act
      final result = await dataSource.getGnomes();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with gnomes, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes[0].name, 'Gnome 1');
          expect(gnomes[1].name, 'Gnome 2');
        },
      );
    });

    test('should return empty list when Brastlewark array is empty', () async {
      // Arrange
      final emptyResponse = {'Brastlewark': []};
      when(() => mockApiClient.get(tUrl))
          .thenAnswer((_) async => Right(emptyResponse));

      // Act
      final result = await dataSource.getGnomes();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with empty list, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes, isEmpty);
        },
      );
    });

    test('should return empty list when Brastlewark field is missing',
        () async {
      // Arrange
      final invalidResponse = {'InvalidField': []};
      when(() => mockApiClient.get(tUrl))
          .thenAnswer((_) async => Right(invalidResponse));

      // Act & Assert
      final result = await dataSource.getGnomes();
      
      result.fold(
        (failure) => fail('Expected Right with empty list, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes, isEmpty);
        },
      );
    });

    test('should return failure when API returns Left (Failure)', () async {
      // Arrange
      const failure = NetworkFailure(message: 'Network error');
      when(() => mockApiClient.get(tUrl))
          .thenAnswer((_) async => const Left(failure));

      // Act & Assert
      final result = await dataSource.getGnomes();
      
      result.fold(
        (failure) {
          expect(failure, isA<NetworkFailure>());
        },
        (gnomes) => fail('Expected Left with failure'),
      );
    });

    test('should handle gnomes with missing optional fields', () async {
      // Arrange
      final responseWithMissingFields = {
        'Brastlewark': [
          {
            'id': 1,
            'name': 'Gnome 1',
            'thumbnail': 'https://example.com/image1.jpg',
            'age': 100,
            'weight': 50.0,
            'height': 120.0,
            // Missing hair_color, professions, and friends
          },
        ],
      };

      when(() => mockApiClient.get(tUrl))
          .thenAnswer((_) async => Right(responseWithMissingFields));

      // Act
      final result = await dataSource.getGnomes();

      // Assert
      result.fold(
        (failure) => fail('Expected Right with gnomes, got Left with failure: $failure'),
        (gnomes) {
          expect(gnomes.length, 1);
          expect(gnomes[0].hairColor, 'Unknown');
          expect(gnomes[0].professions, isEmpty);
          expect(gnomes[0].friends, isEmpty);
        },
      );
    });

    test('should call ApiClient.get with correct URL', () async {
      // Arrange
      when(() => mockApiClient.get(tUrl))
          .thenAnswer((_) async => Right(tJsonResponse));

      // Act
      await dataSource.getGnomes();

      // Assert
      verify(() => mockApiClient.get(tUrl)).called(1);
      verifyNoMoreInteractions(mockApiClient);
    });
  });
}
