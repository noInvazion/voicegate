part of 'auth_bloc.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}

class OtpSent extends AuthState {
  final String verificationId;
  final bool isLogin;
  OtpSent({required this.verificationId, required this.isLogin});
}

class OtpVerified extends AuthState {
  final String uid;
  final String phone;
  final bool isLogin;
  final String name; // only populated for existing users
  OtpVerified({required this.uid, required this.phone, required this.isLogin, this.name = ''});
}

class AuthAuthenticated extends AuthState {
  final String name;
  final String phone;
  final String uid;
  AuthAuthenticated({required this.name, required this.phone, required this.uid});
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
