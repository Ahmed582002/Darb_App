import 'package:darp_app/core/constants/app_colors.dart';
import 'package:darp_app/core/constants/images.dart';
import 'package:darp_app/core/localization/localization_claude.dart';
import 'package:darp_app/core/routes/route_paths.dart';
import 'package:darp_app/core/theme/text_styles.dart';
import 'package:darp_app/core/widgets/custom_button.dart';
import 'package:darp_app/core/widgets/custom_social_button.dart';
import 'package:darp_app/core/widgets/custom_text_field.dart';
import 'package:darp_app/core/widgets/language_toggle_button.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthCubit>().register(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  void _showComingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Coming soon!'),
        backgroundColor: AppColors.textSecondary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sh = MediaQuery.of(context).size.height;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is RegisterSuccessState) {
          context.go(RoutePaths.test);
        } else if (state is RegisterErrorState) {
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
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: const LanguageToggleButton(),
                  ),
                  SizedBox(height: sh * 0.015),

                  Image.asset(AppImages.logo, height: (sh * 0.10).clamp(60, 90)),
                  SizedBox(height: sh * 0.03),

                  Text(
                    l10n.register,
                    style: AppTextStyles.s30w700(context).copyWith(
                      color: AppColors.textPrimary,
                      fontSize: (sh * 0.042).clamp(22, 32),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: sh * 0.01),
                  Text(
                    l10n.createAccountSubtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: sh * 0.035),

                  CustomTextField(
                    hint: l10n.fullName,
                    controller: _nameController,
                    prefixIcon: Icons.person_outline,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                      return null;
                    },
                  ),
                  SizedBox(height: sh * 0.018),
                  CustomTextField(
                    hint: l10n.email,
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.mail_outline,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v.trim())) {
                        return l10n.invalidEmail;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: sh * 0.018),
                  CustomTextField(
                    hint: l10n.phone,
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_android_outlined,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                      if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(v.trim())) {
                        return l10n.invalidPhone;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: sh * 0.018),
                  CustomTextField(
                    hint: l10n.password,
                    controller: _passwordController,
                    isPassword: true,
                    prefixIcon: Icons.lock_outline,
                    validator: (v) {
                      if (v == null || v.isEmpty) return l10n.fieldRequired;
                      if (v.length < 8) return l10n.passwordTooShort;
                      return null;
                    },
                  ),
                  SizedBox(height: sh * 0.035),

                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) => CustomButton(
                      text: l10n.register,
                      icon: Icons.arrow_forward,
                      isLoading: state is RegisterLoadingState,
                      onPressed: _submit,
                    ),
                  ),
                  SizedBox(height: sh * 0.03),

                  _OrDivider(label: l10n.orSignUpWith),
                  SizedBox(height: sh * 0.025),

                  Row(
                    children: [
                      Expanded(
                        child: CustomSocialButton(
                          label: l10n.google,
                          logo: const GoogleLogo(),
                          onPressed: _showComingSoon,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomSocialButton(
                          label: l10n.apple,
                          logo: const AppleLogo(),
                          onPressed: _showComingSoon,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: sh * 0.035),

                  GestureDetector(
                    onTap: () => context.pop(),
                    child: RichText(
                      text: TextSpan(
                        text: '${l10n.alreadyHaveAccount} ',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                        children: [
                          TextSpan(
                            text: l10n.logIn,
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

class _OrDivider extends StatelessWidget {
  final String label;
  const _OrDivider({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border, thickness: 1.5)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.border, thickness: 1.5)),
      ],
    );
  }
}
