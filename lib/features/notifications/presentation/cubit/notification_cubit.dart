import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/notifications/data/models/notification_model.dart';
import 'package:souqplus_vendor_app/features/notifications/data/repositories/notification_repository_impl.dart';

part 'notification_state.dart';

class GetNotificationsUseCase {
  final NotificationRepository repository;
  GetNotificationsUseCase(this.repository);

  Future<ApiResult<List<NotificationEntity>>> call() {
    return repository.getNotifications();
  }
}

class NotificationCubit extends Cubit<NotificationState> {
  final GetNotificationsUseCase getNotificationsUseCase;

  NotificationCubit(this.getNotificationsUseCase)
    : super(const NotificationInitial());

  Future<void> fetchNotifications() async {
    emit(const NotificationLoading());
    final result = await getNotificationsUseCase();
    result.when(
      success: (notifications) => emit(NotificationLoaded(notifications)),
      failure: (error) => emit(
        NotificationError(
          error.apiErrorModel.message ?? 'فشل في تحميل الإشعارات',
        ),
      ),
    );
  }
}
