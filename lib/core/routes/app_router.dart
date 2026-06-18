import 'package:darp_app/features/auth/data/repo/auth_repo_impl.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:darp_app/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:darp_app/features/auth/presentation/screens/login_screen.dart';
import 'package:darp_app/features/auth/presentation/screens/new_password_screen.dart';
import 'package:darp_app/features/auth/presentation/screens/otp_verification_screen.dart';
import 'package:darp_app/features/auth/presentation/screens/register_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../test.dart';
import 'route_names.dart';
import 'route_paths.dart';

final router = GoRouter(
  initialLocation: RoutePaths.login,
  routes: [
    GoRoute(
      name: RouteNames.test,
      path: RoutePaths.test,
      builder: (context, state) => const Test(),
    ),
    GoRoute(
      name: RouteNames.login,
      path: RoutePaths.login,
      builder: (context, state) => BlocProvider(
        create: (_) => AuthCubit(AuthRepoImpl()),
        child: const LoginScreen(),
      ),
    ),
    GoRoute(
      name: RouteNames.register,
      path: RoutePaths.register,
      builder: (context, state) => BlocProvider(
        create: (_) => AuthCubit(AuthRepoImpl()),
        child: const RegisterScreen(),
      ),
    ),
    GoRoute(
      name: RouteNames.forgotPassword,
      path: RoutePaths.forgotPassword,
      builder: (context, state) => BlocProvider(
        create: (_) => AuthCubit(AuthRepoImpl()),
        child: const ForgotPasswordScreen(),
      ),
    ),
    GoRoute(
      name: RouteNames.otpVerification,
      path: RoutePaths.otpVerification,
      builder: (context, state) {
        final email = state.extra as String? ?? '';
        return BlocProvider(
          create: (_) => AuthCubit(AuthRepoImpl()),
          child: OtpVerificationScreen(email: email),
        );
      },
    ),
    GoRoute(
      name: RouteNames.newPassword,
      path: RoutePaths.newPassword,
      builder: (context, state) => BlocProvider(
        create: (_) => AuthCubit(AuthRepoImpl()),
        child: const NewPasswordScreen(),
      ),
    ),
  ],
);
