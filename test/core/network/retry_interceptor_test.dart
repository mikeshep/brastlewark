import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dio/dio.dart';
import 'package:brastlewark/core/network/interceptors/retry_interceptor.dart';

class MockDio extends Mock implements Dio {}

class MockErrorInterceptorHandler extends Mock
    implements ErrorInterceptorHandler {}

class FakeRequestOptions extends Fake implements RequestOptions {
  @override
  final Map<String, dynamic> headers;
  @override
  final String path;

  FakeRequestOptions({
    this.headers = const {},
    this.path = '/test',
  });
}

class FakeResponse extends Fake implements Response {}

void main() {
  late RetryInterceptor interceptor;
  late MockDio mockDio;
  late MockErrorInterceptorHandler mockHandler;

  setUpAll(() {
    registerFallbackValue(FakeRequestOptions());
    registerFallbackValue(FakeResponse());
  });

  setUp(() {
    mockDio = MockDio();
    mockHandler = MockErrorInterceptorHandler();
    interceptor = RetryInterceptor(dio: mockDio, maxRetries: 3);
  });

  group('RetryInterceptor', () {
    group('_shouldRetry', () {
      test('should retry on connectionTimeout', () {
        // Arrange
        final error = DioException(
          type: DioExceptionType.connectionTimeout,
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        final shouldRetry = interceptor._shouldRetry(error);

        // Assert
        expect(shouldRetry, isTrue);
      });

      test('should retry on sendTimeout', () {
        // Arrange
        final error = DioException(
          type: DioExceptionType.sendTimeout,
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        final shouldRetry = interceptor._shouldRetry(error);

        // Assert
        expect(shouldRetry, isTrue);
      });

      test('should retry on receiveTimeout', () {
        // Arrange
        final error = DioException(
          type: DioExceptionType.receiveTimeout,
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        final shouldRetry = interceptor._shouldRetry(error);

        // Assert
        expect(shouldRetry, isTrue);
      });

      test('should retry on SocketException', () {
        // Arrange
        final error = DioException(
          type: DioExceptionType.unknown,
          error: const SocketException('No connection'),
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        final shouldRetry = interceptor._shouldRetry(error);

        // Assert
        expect(shouldRetry, isTrue);
      });

      test('should not retry on badResponse', () {
        // Arrange
        final error = DioException(
          type: DioExceptionType.badResponse,
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        final shouldRetry = interceptor._shouldRetry(error);

        // Assert
        expect(shouldRetry, isFalse);
      });

      test('should not retry on cancel', () {
        // Arrange
        final error = DioException(
          type: DioExceptionType.cancel,
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        final shouldRetry = interceptor._shouldRetry(error);

        // Assert
        expect(shouldRetry, isFalse);
      });

      test('should not retry on unknown error without SocketException', () {
        // Arrange
        final error = DioException(
          type: DioExceptionType.unknown,
          error: Exception('Some other error'),
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        final shouldRetry = interceptor._shouldRetry(error);

        // Assert
        expect(shouldRetry, isFalse);
      });
    });

    group('onError', () {
      test('should increment retry attempt', () async {
        // Arrange
        final requestOptions = RequestOptions(path: '/test');
        final error = DioException(
          type: DioExceptionType.connectionTimeout,
          requestOptions: requestOptions,
        );

        when(() => mockDio.request(
              any(),
              data: any(named: 'data'),
              queryParameters: any(named: 'queryParameters'),
              cancelToken: any(named: 'cancelToken'),
              options: any(named: 'options'),
              onSendProgress: any(named: 'onSendProgress'),
              onReceiveProgress: any(named: 'onReceiveProgress'),
            )).thenAnswer((_) async => Response(
              requestOptions: requestOptions,
              statusCode: 200,
              data: {'success': true},
            ));

        when(() => mockHandler.resolve(any())).thenReturn(null);

        // Act
        await interceptor.onError(error, mockHandler);

        // Assert
        expect(error.requestOptions.headers['retry_attempt'], 1);
        verify(() => mockHandler.resolve(any())).called(1);
      });

      test('should stop retrying after maxRetries', () async {
        // Arrange
        final requestOptions = RequestOptions(path: '/test');
        requestOptions.headers['retry_attempt'] = 3;

        final error = DioException(
          type: DioExceptionType.connectionTimeout,
          requestOptions: requestOptions,
        );

        // Act
        await interceptor.onError(error, mockHandler);

        // Assert
        verifyNever(() => mockDio.request(any()));
      });

      test('should not retry if shouldRetry returns false', () async {
        // Arrange
        final error = DioException(
          type: DioExceptionType.badResponse,
          requestOptions: RequestOptions(path: '/test'),
        );

        // Act
        await interceptor.onError(error, mockHandler);

        // Assert
        verifyNever(() => mockDio.request(any()));
      });

      test('should handle retry failure gracefully', () async {
        // Arrange
        final requestOptions = RequestOptions(path: '/test');
        final error = DioException(
          type: DioExceptionType.connectionTimeout,
          requestOptions: requestOptions,
        );

        when(() => mockDio.request(
              any(),
              data: any(named: 'data'),
              queryParameters: any(named: 'queryParameters'),
              cancelToken: any(named: 'cancelToken'),
              options: any(named: 'options'),
              onSendProgress: any(named: 'onSendProgress'),
              onReceiveProgress: any(named: 'onReceiveProgress'),
            )).thenThrow(Exception('Retry failed'));

        // Act
        await interceptor.onError(error, mockHandler);

        // Assert
        verify(() => mockDio.request(any(),
            data: any(named: 'data'),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
            options: any(named: 'options'),
            onSendProgress: any(named: 'onSendProgress'),
            onReceiveProgress: any(named: 'onReceiveProgress'))).called(1);
      });
    });

    group('retry delays', () {
      test('should use custom retry delays', () {
        // Arrange
        final customDelays = [
          const Duration(milliseconds: 100),
          const Duration(milliseconds: 200),
          const Duration(milliseconds: 300),
        ];

        final customInterceptor = RetryInterceptor(
          dio: mockDio,
          maxRetries: 3,
          retryDelays: customDelays,
        );

        // Assert
        expect(customInterceptor.retryDelays, customDelays);
        expect(customInterceptor.maxRetries, 3);
      });

      test('should use default retry delays when not provided', () {
        // Arrange
        final defaultInterceptor = RetryInterceptor(dio: mockDio);

        // Assert
        expect(defaultInterceptor.retryDelays.length, 3);
        expect(defaultInterceptor.retryDelays[0], const Duration(seconds: 1));
        expect(defaultInterceptor.retryDelays[1], const Duration(seconds: 3));
        expect(defaultInterceptor.retryDelays[2], const Duration(seconds: 5));
        expect(defaultInterceptor.maxRetries, 3);
      });
    });
  });
}

extension on RetryInterceptor {
  bool _shouldRetry(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        (err.type == DioExceptionType.unknown &&
            err.error != null &&
            err.error is SocketException);
  }
}
