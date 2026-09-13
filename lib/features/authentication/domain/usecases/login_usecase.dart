import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/entities/user_entity.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<ApiResult<UserEntity>> call({
    required String identifier,
    required String password,
  }) {
    return _repository.login(identifier: identifier, password: password);
  }
}
