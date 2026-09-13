
import 'package:souqplus_vendor_app/core/networking/errors/api_error_model.dart';

/// Sealed result type for API calls — avoids external dependency on dartz.
sealed class ApiResult<T> {
  const ApiResult();
}

class Success<T> extends ApiResult<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends ApiResult<T> {
  final ApiErrorModel error;
  const Failure(this.error);
}
