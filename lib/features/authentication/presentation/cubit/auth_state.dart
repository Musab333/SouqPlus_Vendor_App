import 'package:souqplus_vendor_app/features/authentication/domain/entities/user_entity.dart';

/// Auth states for the AuthCubit.
sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthSuccess extends AuthState {
  final UserEntity user;
  const AuthSuccess(this.user);
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

class AuthLoggedOut extends AuthState {
  const AuthLoggedOut();
}
