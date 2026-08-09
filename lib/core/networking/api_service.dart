import 'package:dio/dio.dart';
import 'package:souqplus_vendor_app/core/Cache/secure_storage_helper.dart';
import 'package:souqplus_vendor_app/core/networking/api_constants.dart';

/// Shared Dio API client — single instance used by all feature data sources.
class ApiService {
  ApiService._();

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout:
          Duration(seconds: ApiConstants.connectTimeout),
      receiveTimeout:
          Duration(seconds: ApiConstants.receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  )..interceptors.addAll([
      _AuthInterceptor(),
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    ]);

  static Dio get dio => _dio;
}

/// Interceptor that attaches the auth token to every request.
class _AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await SecureStorageHelper.read(key: 'auth_token');
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
