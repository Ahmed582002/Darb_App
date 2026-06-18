import 'package:darp_app/core/constants/app_colors.dart';
import 'package:darp_app/core/constants/images.dart';
import 'package:darp_app/core/localization/localization_claude.dart';
import 'package:darp_app/core/routes/route_paths.dart';
import 'package:darp_app/core/theme/text_styles.dart';
import 'package:darp_app/core/widgets/custom_button.dart';
import 'package:darp_app/core/widgets/custom_text_field.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_states.dart';
import 'package:darp_app/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _hasMinLength = false;
  bool _hasSymbol = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() {
    final v = _passwordController.text;
    setState(() {
      _hasMinLength = v.length >= 8;
      _hasSymbol = RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(v);
    });
  }

  @override
  void dispose() {
    _passwordController.removeListener(_onPasswordChanged);
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthCubit>().resetPassword(
      newPassword: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sh = MediaQuery.of(context).size.height;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is ResetPasswordSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.success),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
          context.go(RoutePaths.login);
        } else if (state is ResetPasswordErrorState) {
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
        appBar: AuthAppBar(title: l10n.resetPasswordTitle),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sh * 0.04),

                  Center(
                    child: Image.asset(
                      AppImages.logo,
                      height: (sh * 0.095).clamp(55, 85),
                    ),
                  ),
                  SizedBox(height: sh * 0.04),

                  Text(
                    l10n.createNewPassword,
                    style: AppTextStyles.s30w700(context).copyWith(
                      color: AppColors.textPrimary,
                      fontSize: (sh * 0.038).clamp(20, 28),
                    ),
                  ),
                  SizedBox(height: sh * 0.01),
                  Text(
                    l10n.createNewPasswordSubtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: sh * 0.035),

                  CustomTextField(
                    label: l10n.newPassword,
                    hint: l10n.passwordHint,
                    controller: _passwordController,
                    isPassword: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return l10n.fieldRequired;
                      if (v.length < 8) return l10n.passwordTooShort;
                      return null;
                    },
                  ),
                  SizedBox(height: sh * 0.02),

                  CustomTextField(
                    label: l10n.confirmPassword,
                    hint: l10n.repeatPassword,
                    controller: _confirmController,
                    isPassword: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return l10n.fieldRequired;
                      if (v != _passwordController.text) {
                        return l10n.passwordsDoNotMatch;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: sh * 0.02),

                  // Strength chips
                  Row(
                    children: [
                      _StrengthChip(label: l10n.eightPlusChars, isValid: _hasMinLength),
                      const SizedBox(width: 10),
                      _StrengthChip(label: l10n.oneSymbol, isValid: _hasSymbol),
                    ],
                  ),
                  SizedBox(height: sh * 0.04),

                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) => CustomButton(
                      text: l10n.resetPasswordTitle,
                      icon: Icons.arrow_forward,
                      isLoading: state is ResetPasswordLoadingState,
                      onPressed: _submit,
                    ),
                  ),
                  SizedBox(height: sh * 0.035),

                  Center(
                    child: GestureDetector(
                      onTap: () {},
                      child: RichText(
                        text: TextSpan(
                          text: '${l10n.havingTrouble} ',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: l10n.contactSupport,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: sh * 0.04),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StrengthChip extends StatelessWidget {
  final String label;
  final bool isValid;

  const _StrengthChip({required this.label, required this.isValid});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isValid ? AppColors.primary.withValues(alpha: 0.08) : AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isValid ? AppColors.primary : AppColors.border,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 14,
            color: isValid ? AppColors.primary : AppColors.textSecondary,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isValid ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
