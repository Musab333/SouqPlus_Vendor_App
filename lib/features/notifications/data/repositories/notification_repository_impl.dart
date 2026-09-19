import 'package:souqplus_vendor_app/core/networking/api/api_endpoints.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/core/networking/api/dio_consumer.dart';
import 'package:souqplus_vendor_app/core/networking/errors/error_handler.dart';
import 'package:souqplus_vendor_app/features/notifications/data/models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final DioConsumer apiConsumer;

  NotificationRemoteDataSourceImpl(this.apiConsumer);

  @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await apiConsumer.get(ApiEndpoints.vendorNotifications);
      if (response is List) {
        return response.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>)).toList();
      }
      return NotificationModel.mockList();
    } catch (_) {
      return NotificationModel.mockList();
    }
  }
}

abstract class NotificationRepository {
  Future<ApiResult<List<NotificationEntity>>> getNotifications();
}

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<List<NotificationEntity>>> getNotifications() async {
    try {
      final notifications = await remoteDataSource.getNotifications();
      return ApiResult.success(notifications);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
