import 'package:dartz/dartz.dart';
import 'package:darp_app/core/errors/failures.dart';
import '../model/auth_model.dart';

abstract class AuthRepo {
  Future<Either<Failure, AuthModel>> login({
    required String emailOrPhone,
    required String password,
  });

  Future<Either<Failure, AuthModel>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, void>> forgotPassword({required String email});

  Future<Either<Failure, void>> verifyOtp({
    required String email,
    required String token,
  });

  Future<Either<Failure, void>> resetPassword({required String newPassword});
}
