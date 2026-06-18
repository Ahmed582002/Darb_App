import 'package:darp_app/features/auth/data/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_states.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;

  AuthCubit(this._authRepo) : super(const AuthInitial());

  Future<void> login({
    required String emailOrPhone,
    required String password,
  }) async {
    emit(const LoginLoadingState());
    final result = await _authRepo.login(
      emailOrPhone: emailOrPhone,
      password: password,
    );
    result.fold(
      (failure) => emit(LoginErrorState(failure.message)),
      (user) => emit(LoginSuccessState(user)),
    );
  }

  Future<void> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    emit(const RegisterLoadingState());
    final result = await _authRepo.register(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    result.fold(
      (failure) => emit(RegisterErrorState(failure.message)),
      (user) => emit(RegisterSuccessState(user)),
    );
  }

  Future<void> logout() async {
    emit(const LogoutLoadingState());
    final result = await _authRepo.logout();
    result.fold(
      (failure) => emit(LogoutErrorState(failure.message)),
      (_) => emit(const LogoutSuccessState()),
    );
  }

  Future<void> forgotPassword({required String email}) async {
    emit(const ForgotPasswordLoadingState());
    final result = await _authRepo.forgotPassword(email: email);
    result.fold(
      (failure) => emit(ForgotPasswordErrorState(failure.message)),
      (_) => emit(ForgotPasswordSuccessState(email)),
    );
  }

  Future<void> verifyOtp({
    required String email,
    required String token,
  }) async {
    emit(const VerifyOtpLoadingState());
    final result = await _authRepo.verifyOtp(email: email, token: token);
    result.fold(
      (failure) => emit(VerifyOtpErrorState(failure.message)),
      (_) => emit(const VerifyOtpSuccessState()),
    );
  }

  Future<void> resetPassword({required String newPassword}) async {
    emit(const ResetPasswordLoadingState());
    final result = await _authRepo.resetPassword(newPassword: newPassword);
    result.fold(
      (failure) => emit(ResetPasswordErrorState(failure.message)),
      (_) => emit(const ResetPasswordSuccessState()),
    );
  }
}
