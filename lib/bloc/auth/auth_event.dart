part of 'auth_bloc.dart';

abstract class AuthEvent {}

class PhoneSubmitted extends AuthEvent {
  final String phone;
  final bool isLogin;
  PhoneSubmitted(this.phone, {this.isLogin = false});
}

class OtpSubmitted extends AuthEvent {
  final String otp;
  final String verificationId;
  OtpSubmitted({required this.otp, required this.verificationId});
}

class RegisterSubmitted extends AuthEvent {
  final String firstName;
  final String lastName;
  final String phone;
  RegisterSubmitted({required this.firstName, required this.lastName, required this.phone});
}

class LogoutRequested extends AuthEvent {}
