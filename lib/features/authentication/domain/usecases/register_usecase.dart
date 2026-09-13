
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/entities/user_entity.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<ApiResult<UserEntity>> call({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    return _repository.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
  }
}
