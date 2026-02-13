import 'package:flutter_test/flutter_test.dart';
import 'package:brastlewark/core/error/failures.dart';

void main() {
  group('Failure', () {
    group('NetworkFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = NetworkFailure();

        // Assert
        expect(failure.message, 'No internet connection');
        expect(failure.statusCode, isNull);
      });

      test('should create instance with custom message', () {
        // Act
        const failure = NetworkFailure(message: 'Custom network error');

        // Assert
        expect(failure.message, 'Custom network error');
        expect(failure.statusCode, isNull);
      });

      test('should create instance with status code', () {
        // Act
        const failure = NetworkFailure(message: 'Network error', statusCode: 503);

        // Assert
        expect(failure.message, 'Network error');
        expect(failure.statusCode, 503);
      });

      test('should support equality', () {
        // Arrange
        const failure1 = NetworkFailure(message: 'Error', statusCode: 503);
        const failure2 = NetworkFailure(message: 'Error', statusCode: 503);
        const failure3 = NetworkFailure(message: 'Different', statusCode: 503);

        // Assert
        expect(failure1, equals(failure2));
        expect(failure1, isNot(equals(failure3)));
      });
    });

    group('ServerFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = ServerFailure();

        // Assert
        expect(failure.message, 'Server error occurred');
        expect(failure.statusCode, isNull);
      });

      test('should create instance with custom message and status code', () {
        // Act
        const failure = ServerFailure(message: 'Internal server error', statusCode: 500);

        // Assert
        expect(failure.message, 'Internal server error');
        expect(failure.statusCode, 500);
      });

      test('should support equality based on message and statusCode', () {
        // Arrange
        const failure1 = ServerFailure(message: 'Error', statusCode: 500);
        const failure2 = ServerFailure(message: 'Error', statusCode: 500);
        const failure3 = ServerFailure(message: 'Error', statusCode: 503);

        // Assert
        expect(failure1, equals(failure2));
        expect(failure1, isNot(equals(failure3)));
      });
    });

    group('TimeoutFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = TimeoutFailure();

        // Assert
        expect(failure.message, 'Connection timeout');
        expect(failure.statusCode, isNull);
      });

      test('should create instance with custom message', () {
        // Act
        const failure = TimeoutFailure(message: 'Request timeout');

        // Assert
        expect(failure.message, 'Request timeout');
      });
    });

    group('CacheFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = CacheFailure();

        // Assert
        expect(failure.message, 'Cache failure');
      });

      test('should create instance with custom message', () {
        // Act
        const failure = CacheFailure(message: 'Cache write error');

        // Assert
        expect(failure.message, 'Cache write error');
      });
    });

    group('ValidationFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = ValidationFailure();

        // Assert
        expect(failure.message, 'Validation error');
      });

      test('should create instance with custom message', () {
        // Act
        const failure = ValidationFailure(message: 'Invalid email format');

        // Assert
        expect(failure.message, 'Invalid email format');
      });
    });

    group('AuthFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = AuthFailure();

        // Assert
        expect(failure.message, 'Authentication failed');
      });

      test('should create instance with custom message and status code', () {
        // Act
        const failure = AuthFailure(message: 'Invalid credentials', statusCode: 401);

        // Assert
        expect(failure.message, 'Invalid credentials');
        expect(failure.statusCode, 401);
      });
    });

    group('UnauthorizedFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = UnauthorizedFailure();

        // Assert
        expect(failure.message, 'Unauthorized access');
      });

      test('should create instance with custom message', () {
        // Act
        const failure = UnauthorizedFailure(message: 'Access denied', statusCode: 403);

        // Assert
        expect(failure.message, 'Access denied');
        expect(failure.statusCode, 403);
      });
    });

    group('InputFailure', () {
      test('should create instance with default message', () {
        // Act
        const failure = InputFailure();

        // Assert
        expect(failure.message, 'Invalid input');
      });

      test('should create instance with custom message', () {
        // Act
        const failure = InputFailure(message: 'Field cannot be empty');

        // Assert
        expect(failure.message, 'Field cannot be empty');
      });
    });

    group('Failure props', () {
      test('should include message and statusCode in props', () {
        // Arrange
        const failure = ServerFailure(message: 'Error', statusCode: 500);

        // Assert
        expect(failure.props, [failure.message, failure.statusCode]);
      });

      test('should have same hashCode for equal failures', () {
        // Arrange
        const failure1 = NetworkFailure(message: 'Error');
        const failure2 = NetworkFailure(message: 'Error');

        // Assert
        expect(failure1.hashCode, equals(failure2.hashCode));
      });

      test('should have different hashCode for different failures', () {
        // Arrange
        const failure1 = NetworkFailure(message: 'Error 1');
        const failure2 = NetworkFailure(message: 'Error 2');

        // Assert
        expect(failure1.hashCode, isNot(equals(failure2.hashCode)));
      });
    });

    group('Failure type checking', () {
      test('should correctly identify failure types', () {
        // Arrange
        const networkFailure = NetworkFailure();
        const serverFailure = ServerFailure();
        const timeoutFailure = TimeoutFailure();
        const authFailure = AuthFailure();

        // Assert
        expect(networkFailure, isA<NetworkFailure>());
        expect(networkFailure, isA<Failure>());
        expect(serverFailure, isA<ServerFailure>());
        expect(serverFailure, isA<Failure>());
        expect(timeoutFailure, isA<TimeoutFailure>());
        expect(authFailure, isA<AuthFailure>());
      });

      test('should distinguish between different failure types', () {
        // Arrange
        const networkFailure = NetworkFailure();
        const serverFailure = ServerFailure();

        // Assert
        expect(networkFailure, isNot(isA<ServerFailure>()));
        expect(serverFailure, isNot(isA<NetworkFailure>()));
      });
    });
  });
}
