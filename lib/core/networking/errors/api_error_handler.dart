import 'dart:ffi';

import 'package:dio/dio.dart';
import 'package:souqplus_vendor_app/core/networking/errors/api_error_model.dart';

/// Maps Dio exceptions and generic errors to a consistent [ApiErrorModel].
class ApiErrorHandler {
  ApiErrorHandler._();

  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    }
    return const ApiErrorModel(message: 'حدث خطأ غير متوقع، حاول مرة أخرى');
  }

  static ApiErrorModel _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiErrorModel(
          message: 'انتهت مهلة الاتصال بالخادم',
          statusCode: 408,
        );
      case DioExceptionType.sendTimeout:
        return const ApiErrorModel(
          message: 'انتهت مهلة إرسال البيانات',
          statusCode: 408,
        );
      case DioExceptionType.receiveTimeout:
        return const ApiErrorModel(
          message: 'انتهت مهلة استقبال البيانات',
          statusCode: 408,
        );
      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);
      case DioExceptionType.cancel:
        return const ApiErrorModel(message: 'تم إلغاء الطلب');
      case DioExceptionType.connectionError:
        return const ApiErrorModel(message: 'لا يوجد اتصال بالإنترنت');
      case DioExceptionType.badCertificate:
        return const ApiErrorModel(message: 'شهادة الأمان غير صالحة');
      case DioExceptionType.unknown:
        return const ApiErrorModel(message: 'حدث خطأ غير متوقع، حاول مرة أخرى');
      case DioExceptionType.transformTimeout:
        return const ApiErrorModel(
          message: 'حدث خطأ في زمن الاستجابة، حاول مرة أخرى',
        );
    }
  }

  static ApiErrorModel _handleBadResponse(Response? response) {
    if (response == null) {
      return const ApiErrorModel(message: 'لا توجد استجابة من الخادم');
    }

    final statusCode = response.statusCode ?? 0;
    final data = response.data;

    // Try to parse server error response
    if (data is Map<String, dynamic>) {
      return ApiErrorModel.fromJson(data).copyWith(statusCode: statusCode);
    }

    switch (statusCode) {
      case 400:
        return ApiErrorModel(message: 'طلب غير صالح', statusCode: statusCode);
      case 401:
        return ApiErrorModel(
          message: 'غير مصرح، يرجى تسجيل الدخول مرة أخرى',
          statusCode: statusCode,
        );
      case 403:
        return ApiErrorModel(
          message: 'ليس لديك صلاحية للوصول',
          statusCode: statusCode,
        );
      case 404:
        return ApiErrorModel(
          message: 'البيانات المطلوبة غير موجودة',
          statusCode: statusCode,
        );
      case 422:
        return ApiErrorModel(
          message: 'البيانات المدخلة غير صالحة',
          statusCode: statusCode,
        );
      case 500:
        return ApiErrorModel(
          message: 'خطأ في الخادم، حاول لاحقاً',
          statusCode: statusCode,
        );
      default:
        return ApiErrorModel(
          message: 'حدث خطأ (رمز: $statusCode)',
          statusCode: statusCode,
        );
    }
  }
}

/// Extension to add copyWith to ApiErrorModel
extension ApiErrorModelCopyWith on ApiErrorModel {
  ApiErrorModel copyWith({
    String? message,
    int? statusCode,
    Map<String, dynamic>? errors,
  }) {
    return ApiErrorModel(
      message: message ?? this.message,
      statusCode: statusCode ?? this.statusCode,
      errors: errors ?? this.errors,
    );
  }
}
