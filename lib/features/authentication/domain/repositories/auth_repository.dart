import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/entities/user_entity.dart';

/// Abstract auth repository — domain contract for authentication operations.
abstract class AuthRepository {
  Future<ApiResult<UserEntity>> login({
    required String identifier,
    required String password,
  });

  Future<ApiResult<UserEntity>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String storeName,
    required String city,
    String? address,
    String? description,
    bool hasDelivery,
  });
}
