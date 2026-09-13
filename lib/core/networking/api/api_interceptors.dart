import 'package:dio/dio.dart';
import 'package:souqplus_vendor_app/core/cache/cache_helper.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_endpoints.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[ApiEndpoints.token] =
        CacheHelper().getData(key: ApiEndpoints.token) != null
        ? 'FOODAPI ${CacheHelper().getData(key: ApiEndpoints.token)}'
        : null;
    super.onRequest(options, handler);
  }
}
