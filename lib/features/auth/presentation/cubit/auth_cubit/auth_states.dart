import 'package:darp_app/features/auth/data/model/auth_model.dart';

sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

// ── Login ──────────────────────────────────────────────────────────────────
final class LoginLoadingState extends AuthState {
  const LoginLoadingState();
}

final class LoginSuccessState extends AuthState {
  final AuthModel user;
  const LoginSuccessState(this.user);
}

final class LoginErrorState extends AuthState {
  final String message;
  const LoginErrorState(this.message);
}

// ── Register ───────────────────────────────────────────────────────────────
final class RegisterLoadingState extends AuthState {
  const RegisterLoadingState();
}

final class RegisterSuccessState extends AuthState {
  final AuthModel user;
  const RegisterSuccessState(this.user);
}

final class RegisterErrorState extends AuthState {
  final String message;
  const RegisterErrorState(this.message);
}

// ── Logout ─────────────────────────────────────────────────────────────────
final class LogoutLoadingState extends AuthState {
  const LogoutLoadingState();
}

final class LogoutSuccessState extends AuthState {
  const LogoutSuccessState();
}

final class LogoutErrorState extends AuthState {
  final String message;
  const LogoutErrorState(this.message);
}

// ── Forgot Password ────────────────────────────────────────────────────────
final class ForgotPasswordLoadingState extends AuthState {
  const ForgotPasswordLoadingState();
}

final class ForgotPasswordSuccessState extends AuthState {
  final String email;
  const ForgotPasswordSuccessState(this.email);
}

final class ForgotPasswordErrorState extends AuthState {
  final String message;
  const ForgotPasswordErrorState(this.message);
}

// ── OTP Verification ───────────────────────────────────────────────────────
final class VerifyOtpLoadingState extends AuthState {
  const VerifyOtpLoadingState();
}

final class VerifyOtpSuccessState extends AuthState {
  const VerifyOtpSuccessState();
}

final class VerifyOtpErrorState extends AuthState {
  final String message;
  const VerifyOtpErrorState(this.message);
}

// ── Reset Password ─────────────────────────────────────────────────────────
final class ResetPasswordLoadingState extends AuthState {
  const ResetPasswordLoadingState();
}

final class ResetPasswordSuccessState extends AuthState {
  const ResetPasswordSuccessState();
}

final class ResetPasswordErrorState extends AuthState {
  final String message;
  const ResetPasswordErrorState(this.message);
}
