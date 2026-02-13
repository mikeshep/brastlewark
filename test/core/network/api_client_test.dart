import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:brastlewark/core/network/api_client.dart';
import 'package:brastlewark/core/error/failures.dart';

class MockDio extends Mock implements Dio {}

class FakeRequestOptions extends Fake implements RequestOptions {}

void main() {
  late ApiClient apiClient;
  late MockDio mockDio;

  setUpAll(() {
    registerFallbackValue(FakeRequestOptions());
  });

  setUp(() {
    mockDio = MockDio();
    apiClient = ApiClient(mockDio);
  });

  group('ApiClient GET', () {
    const tPath = '/test';
    final tQueryParameters = {'key': 'value'};
    final tResponseData = {'data': 'test'};

    test('should return Right with data when GET request succeeds', () async {
      // Arrange
      when(() => mockDio.get(tPath, queryParameters: tQueryParameters))
          .thenAnswer((_) async => Response(
                data: tResponseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: tPath),
              ));

      // Act
      final result = await apiClient.get(tPath, queryParameters: tQueryParameters);

      // Assert
      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not return failure'),
        (data) => expect(data, tResponseData),
      );
      verify(() => mockDio.get(tPath, queryParameters: tQueryParameters)).called(1);
    });

    test('should return Right with data when GET request succeeds without query params',
        () async {
      // Arrange
      when(() => mockDio.get(tPath, queryParameters: null))
          .thenAnswer((_) async => Response(
                data: tResponseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: tPath),
              ));

      // Act
      final result = await apiClient.get(tPath);

      // Assert
      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not return failure'),
        (data) => expect(data, tResponseData),
      );
    });

    test('should return Left with ServerFailure when timeout occurs', () async {
      // Arrange
      when(() => mockDio.get(tPath, queryParameters: any(named: 'queryParameters')))
          .thenThrow(DioException(
        type: DioExceptionType.connectionTimeout,
        requestOptions: RequestOptions(path: tPath),
      ));

      // Act
      final result = await apiClient.get(tPath);

      // Assert
      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(failure.message, 'Connection timeout');
        },
        (data) => fail('Should not return data'),
      );
    });

    test('should return Left with UnauthorizedFailure on 401', () async {
      // Arrange
      when(() => mockDio.get(tPath, queryParameters: any(named: 'queryParameters')))
          .thenThrow(DioException(
        type: DioExceptionType.badResponse,
        response: Response(
          statusCode: 401,
          data: {'message': 'Unauthorized'},
          requestOptions: RequestOptions(path: tPath),
        ),
        requestOptions: RequestOptions(path: tPath),
      ));

      // Act
      final result = await apiClient.get(tPath);

      // Assert
      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<UnauthorizedFailure>());
          expect(failure.message, 'Unauthorized');
        },
        (data) => fail('Should not return data'),
      );
    });

    test('should return Left with ServerFailure on 404', () async {
      // Arrange
      when(() => mockDio.get(tPath, queryParameters: any(named: 'queryParameters')))
          .thenThrow(DioException(
        type: DioExceptionType.badResponse,
        response: Response(
          statusCode: 404,
          data: {'message': 'Not Found'},
          requestOptions: RequestOptions(path: tPath),
        ),
        requestOptions: RequestOptions(path: tPath),
      ));

      // Act
      final result = await apiClient.get(tPath);

      // Assert
      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(failure.message, 'Not Found');
        },
        (data) => fail('Should not return data'),
      );
    });

    test('should handle SocketException (no internet)', () async {
      // Arrange
      when(() => mockDio.get(tPath, queryParameters: any(named: 'queryParameters')))
          .thenThrow(DioException(
        type: DioExceptionType.unknown,
        error: const SocketException('No internet'),
        requestOptions: RequestOptions(path: tPath),
      ));

      // Act
      final result = await apiClient.get(tPath);

      // Assert
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(failure.message, 'No internet connection');
        },
        (data) => fail('Should not return data'),
      );
    });
  });

  group('ApiClient POST', () {
    const tPath = '/test';
    final tData = {'name': 'test'};
    final tResponseData = {'id': '123'};

    test('should return Right with data when POST request succeeds', () async {
      // Arrange
      when(() => mockDio.post(tPath, data: tData))
          .thenAnswer((_) async => Response(
                data: tResponseData,
                statusCode: 201,
                requestOptions: RequestOptions(path: tPath),
              ));

      // Act
      final result = await apiClient.post(tPath, data: tData);

      // Assert
      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not return failure'),
        (data) => expect(data, tResponseData),
      );
      verify(() => mockDio.post(tPath, data: tData)).called(1);
    });

    test('should handle DioException in POST', () async {
      // Arrange
      when(() => mockDio.post(tPath, data: tData))
          .thenThrow(DioException(
        type: DioExceptionType.connectionTimeout,
        requestOptions: RequestOptions(path: tPath),
      ));

      // Act
      final result = await apiClient.post(tPath, data: tData);

      // Assert
      expect(result, isA<Left>());
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (data) => fail('Should not return data'),
      );
    });
  });

  group('ApiClient DELETE', () {
    const tPath = '/test/123';
    final tResponseData = {'message': 'Deleted'};

    test('should return Right with data when DELETE request succeeds', () async {
      // Arrange
      when(() => mockDio.delete(tPath))
          .thenAnswer((_) async => Response(
                data: tResponseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: tPath),
              ));

      // Act
      final result = await apiClient.delete(tPath);

      // Assert
      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not return failure'),
        (data) => expect(data, tResponseData),
      );
      verify(() => mockDio.delete(tPath)).called(1);
    });
  });
}
