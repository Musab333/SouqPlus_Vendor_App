import 'package:souqplus_vendor_app/core/networking/api/dio_consumer.dart';
import 'package:souqplus_vendor_app/features/authentication/data/models/auth_response_model.dart';
import 'package:souqplus_vendor_app/features/authentication/data/models/login_request_model.dart';
import 'package:souqplus_vendor_app/features/authentication/data/models/register_request_model.dart';

/// Remote data source for authentication — talks to the API.
/// Currently returns mock data until the real backend is available.
abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(LoginRequestModel request);
  Future<AuthResponseModel> register(RegisterRequestModel request);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(DioConsumer dioConsumer);

  // final ApiConsumer _api;
  // AuthRemoteDataSourceImpl(this._api);

  @override
  Future<AuthResponseModel> login(LoginRequestModel request) async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await _api.post(ApiEndpoints.login, data: request.toJson());
    // return AuthResponseModel.fromJson(response);

    // Mock response
    await Future.delayed(const Duration(milliseconds: 800));
    return const AuthResponseModel(
      token: 'mock_jwt_token_abc123',
      user: UserModel(
        id: '1',
        name: 'أحمد محمد',
        email: 'test@souqplus.com',
        phone: '0912345678',
      ),
    );
  }

  @override
  Future<AuthResponseModel> register(RegisterRequestModel request) async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await _api.post(ApiEndpoints.register, data: request.toJson());
    // return AuthResponseModel.fromJson(response);

    // Mock response
    await Future.delayed(const Duration(milliseconds: 800));
    return AuthResponseModel(
      token: 'mock_jwt_token_new_user',
      user: UserModel(
        id: '2',
        name: request.name,
        email: request.email,
        phone: request.phone,
      ),
    );
  }
}
