import 'package:darp_app/core/constants/app_colors.dart';
import 'package:darp_app/core/constants/images.dart';
import 'package:darp_app/core/localization/localization_claude.dart';
import 'package:darp_app/core/routes/route_paths.dart';
import 'package:darp_app/core/theme/text_styles.dart';
import 'package:darp_app/core/widgets/custom_button.dart';
import 'package:darp_app/core/widgets/custom_text_field.dart';
import 'package:darp_app/core/widgets/language_toggle_button.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:darp_app/features/auth/presentation/cubit/auth_cubit/auth_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthCubit>().forgotPassword(
      email: _emailController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sh = MediaQuery.of(context).size.height;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is ForgotPasswordSuccessState) {
          context.push(RoutePaths.otpVerification, extra: state.email);
        } else if (state is ForgotPasswordErrorState) {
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
        appBar: AuthAppBar(title: l10n.forgetPasswordTitle),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: sh * 0.045),

                  Image.asset(AppImages.logo, height: (sh * 0.10).clamp(60, 90)),
                  SizedBox(height: sh * 0.04),

                  Text(
                    l10n.resetPasswordTitle,
                    style: AppTextStyles.s30w700(context).copyWith(
                      color: AppColors.textPrimary,
                      fontSize: (sh * 0.038).clamp(20, 28),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: sh * 0.012),
                  Text(
                    l10n.resetPasswordSubtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: sh * 0.045),

                  CustomTextField(
                    label: l10n.emailAddress,
                    hint: l10n.emailAddressHint,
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
                  SizedBox(height: sh * 0.04),

                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) => CustomButton(
                      text: l10n.sendLink,
                      icon: Icons.send_outlined,
                      isLoading: state is ForgotPasswordLoadingState,
                      onPressed: _submit,
                    ),
                  ),
                  SizedBox(height: sh * 0.035),

                  GestureDetector(
                    onTap: () => context.pop(),
                    child: RichText(
                      text: TextSpan(
                        text: '${l10n.rememberedPassword} ',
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

/// Shared AppBar for all inner auth screens.
/// The language toggle is placed at AlignmentDirectional.topStart:
/// left side in English (LTR) and right side in Arabic (RTL).
/// The back button is on the opposite side.
class AuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const AuthAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.scaffoldBackground,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          children: [
            // topStart: left in LTR (English), right in RTL (Arabic)
            const LanguageToggleButton(),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            // topEnd: right in LTR (English), left in RTL (Arabic)
            IconButton(
              icon: Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.arrow_forward
                    : Icons.arrow_back,
                color: AppColors.primary,
              ),
              onPressed: () => context.pop(),
            ),
          ],
        ),
      ),
    );
  }
}
