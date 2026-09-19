import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/core/networking/errors/api_error_handler.dart';
import 'package:souqplus_vendor_app/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/authentication/data/models/login_request_model.dart';
import 'package:souqplus_vendor_app/features/authentication/data/models/register_request_model.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/entities/user_entity.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _dataSource;

  AuthRepositoryImpl(this._dataSource);

  @override
  Future<ApiResult<UserEntity>> login({
    required String identifier,
    required String password,
  }) async {
    try {
      final response = await _dataSource.login(
        LoginRequestModel(identifier: identifier, password: password),
      );
      return Success(response.user);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<UserEntity>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String storeName,
    required String city,
    String? address,
    String? description,
    bool hasDelivery = false,
  }) async {
    try {
      final response = await _dataSource.register(
        RegisterRequestModel(
          name: name,
          email: email,
          phone: phone,
          password: password,
          storeName: storeName,
          city: city,
          address: address,
          description: description,
          hasDelivery: hasDelivery,
        ),
      );
      return Success(response.user);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }
}
