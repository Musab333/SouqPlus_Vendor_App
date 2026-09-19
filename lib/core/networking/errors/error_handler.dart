import 'package:souqplus_vendor_app/core/networking/errors/api_error_model.dart';

import 'api_error_handler.dart';

/// Compatibility wrapper to keep existing `ErrorHandler.handle` calls working.
class ErrorHandler {
  static ApiErrorModel handle(dynamic error) => ApiErrorHandler.handle(error);
}
