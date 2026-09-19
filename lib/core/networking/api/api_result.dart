
import 'package:souqplus_vendor_app/core/networking/errors/api_error_model.dart';

/// Sealed result type for API calls — avoids external dependency on dartz.
sealed class ApiResult<T> {
  const ApiResult();

  static ApiResult<T> success<T>(T data) => Success<T>(data);
  static ApiResult<T> failure<T>(ApiErrorModel error) => Failure<T>(error);
}

class Success<T> extends ApiResult<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends ApiResult<T> {
  final ApiErrorModel apiErrorModel;
  const Failure(this.apiErrorModel);

  // Backward compatibility getter
  ApiErrorModel get error => apiErrorModel;
}

// Extension to provide a convenient when method for handling Success and Failure cases.
extension ApiResultWhen<T> on ApiResult<T> {
  /// Executes the appropriate callback based on the runtime type of the result.
  ///
  /// - If the result is a [Success], the [success] callback is invoked with the
  ///   wrapped data.
  /// - If the result is a [Failure], the [failure] callback is invoked with the
  ///   [Failure] instance itself, allowing access to the error model.
  ///
  /// Returns the value returned by the invoked callback.
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure<T> failure) failure,
  }) {
    if (this is Success<T>) {
      return success((this as Success<T>).data);
    } else if (this is Failure<T>) {
      return failure(this as Failure<T>);
    }
    // Defensive fallback – should never happen with the sealed hierarchy.
    throw StateError('Unhandled ApiResult subtype: ${this.runtimeType}');
  }
}
