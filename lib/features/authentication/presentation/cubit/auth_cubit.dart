import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_vendor_app/core/cache/cache_helper.dart';
import 'package:souqplus_vendor_app/core/cache/secure_storage_helper.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/usecases/login_usecase.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/usecases/register_usecase.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial()) {
    // final dataSource = AuthRemoteDataSourceImpl();
    // final repository = AuthRepositoryImpl(dataSource);
    // _loginUseCase = LoginUseCase(repository);
    // _registerUseCase = RegisterUseCase(repository);
  }

  late final LoginUseCase _loginUseCase;
  late final RegisterUseCase _registerUseCase;

  Future<void> login({
    required String identifier,
    required String password,
  }) async {
    emit(const AuthLoading());

    final result = await _loginUseCase(
      identifier: identifier,
      password: password,
    );

    switch (result) {
      case Success(:final data):
        await SecureStorageHelper.write(
          key: 'auth_token',
          value: 'mock_jwt_token_abc123',
        );
        emit(AuthSuccess(data));
      case Failure(:final error):
        emit(AuthError(error.message));
    }
  }

  Future<void> register({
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
    emit(const AuthLoading());

    final result = await _registerUseCase(
      name: name,
      email: email,
      phone: phone,
      password: password,
      storeName: storeName,
      city: city,
      address: address,
      description: description,
      hasDelivery: hasDelivery,
    );

    switch (result) {
      case Success(:final data):
        await SecureStorageHelper.write(
          key: 'auth_token',
          value: 'mock_jwt_token_new_user',
        );
        emit(AuthSuccess(data));
      case Failure(:final error):
        emit(AuthError(error.message));
    }
  }

  /// Clears all stored credentials and session data.
  Future<void> logout() async {
    emit(const AuthLoading());
    await SecureStorageHelper.deleteAll();
    await CacheHelper().removeData(key: 'auth_token');
    emit(const AuthLoggedOut());
  }
}
