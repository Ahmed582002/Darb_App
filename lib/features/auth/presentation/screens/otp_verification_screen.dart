import 'package:darp_app/core/constants/app_colors.dart';
import 'package:darp_app/core/constants/images.dart';
import 'package:darp_app/core/localization/localization_claude.dart';
import 'package:darp_app/core/routes/route_paths.dart';
import 'package:darp_app/core/theme/text_styles.dart';
import 'package:darp_app/core/widgets/custom_button.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_states.dart';
import 'package:darp_app/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  const OtpVerificationScreen({super.key, required this.email});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const _otpLength = 5;

  final _controllers = List.generate(_otpLength, (_) => TextEditingController());
  final _focusNodes = List.generate(_otpLength, (_) => FocusNode());

  String get _otp => _controllers.map((c) => c.text).join();

  @override
  void dispose() {
    for (final c in _controllers) { c.dispose(); }
    for (final f in _focusNodes) { f.dispose(); }
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  void _onKeyEvent(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _verify() {
    final l10n = AppLocalizations.of(context);
    if (_otp.length < _otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.enterValidOtp),
          backgroundColor: AppColors.warning,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    context.read<AuthCubit>().verifyOtp(email: widget.email, token: _otp);
  }

  void _resend() {
    for (final c in _controllers) { c.clear(); }
    _focusNodes.first.requestFocus();
    context.read<AuthCubit>().forgotPassword(email: widget.email);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sh = MediaQuery.of(context).size.height;
    final sw = MediaQuery.of(context).size.width;
    // Each OTP box gets equal space with 10px gap between — works on any screen width
    final boxSize = ((sw - 48) / _otpLength - 10).clamp(40.0, 64.0);

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is VerifyOtpSuccessState) {
          context.push(RoutePaths.newPassword);
        } else if (state is VerifyOtpErrorState) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        appBar: AuthAppBar(title: l10n.verification),
        // resizeToAvoidBottomInset keeps layout stable when keyboard appears
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: sh * 0.045),

                Image.asset(AppImages.logo, height: (sh * 0.10).clamp(60, 90)),
                SizedBox(height: sh * 0.04),

                Text(
                  l10n.checkYourEmail,
                  style: AppTextStyles.s30w700(context).copyWith(
                    color: AppColors.textPrimary,
                    fontSize: (sh * 0.038).clamp(20, 28),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: sh * 0.012),
                Text(
                  l10n.otpSentMessage,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: sh * 0.05),

                // OTP boxes — responsive width based on screen size
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    _otpLength,
                    (i) => _OtpBox(
                      controller: _controllers[i],
                      focusNode: _focusNodes[i],
                      size: boxSize,
                      onChanged: (v) => _onChanged(i, v),
                      onKeyEvent: (e) => _onKeyEvent(i, e),
                    ),
                  ),
                ),
                SizedBox(height: sh * 0.05),

                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) => CustomButton(
                    text: l10n.verify,
                    isLoading: state is VerifyOtpLoadingState,
                    onPressed: _verify,
                  ),
                ),
                SizedBox(height: sh * 0.035),

                Text(
                  l10n.didntReceiveCode,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: _resend,
                  child: Text(
                    l10n.resendCode,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(height: sh * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final double size;
  final ValueChanged<String> onChanged;
  final ValueChanged<KeyEvent> onKeyEvent;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.size,
    required this.onChanged,
    required this.onKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: onKeyEvent,
        child: TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          style: TextStyle(
            fontSize: size * 0.38,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
          buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.card,
            contentPadding: EdgeInsets.zero,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
        ),
      ),
    );
  }
}
