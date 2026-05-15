import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService = AuthService();

  AuthBloc() : super(AuthInitial()) {
    on<PhoneSubmitted>(_onPhoneSubmitted);
    on<OtpSubmitted>(_onOtpSubmitted);
    on<RegisterSubmitted>(_onRegisterSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onPhoneSubmitted(
    PhoneSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final completer = Completer<AuthState>();

    await _authService.sendOtp(
      phone: event.phone,
      onCodeSent: (verificationId) {
        if (!completer.isCompleted) {
          completer.complete(
            OtpSent(verificationId: verificationId, isLogin: event.isLogin),
          );
        }
      },
      onError: (error) {
        if (!completer.isCompleted) {
          completer.complete(AuthError(error));
        }
      },
    );

    final result = await completer.future;
    emit(result);
  }

  Future<void> _onOtpSubmitted(
    OtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final credential = await _authService.verifyOtp(
        verificationId: event.verificationId,
        otp: event.otp,
      );
      final uid = credential.user!.uid;
      final phone = credential.user!.phoneNumber ?? '';
      final profile = await _authService.getUserProfile(uid);
      if (profile != null) {
        emit(OtpVerified(
          uid: uid,
          phone: phone,
          isLogin: true,
          name: profile['fullName'] ?? 'User',
        ));
      } else {
        emit(OtpVerified(uid: uid, phone: phone, isLogin: false));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final uid = _authService.currentUser?.uid;
      if (uid == null) {
        emit(AuthError('Session expired. Please start again.'));
        return;
      }
      await _authService.saveUserProfile(
        uid: uid,
        firstName: event.firstName,
        lastName: event.lastName,
        phone: event.phone,
      );
      emit(AuthAuthenticated(
        name: '${event.firstName} ${event.lastName}',
        phone: event.phone,
        uid: uid,
      ));
    } catch (e) {
      emit(AuthError('Failed to save profile. Please try again.'));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _authService.signOut();
    emit(AuthInitial());
  }
}