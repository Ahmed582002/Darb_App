import 'package:darp_app/core/constants/app_colors.dart';
import 'package:darp_app/main.dart';
import 'package:flutter/material.dart';

class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: appLocale,
      builder: (context, locale, _) {
        final isArabic = locale.languageCode == 'ar';
        return GestureDetector(
          onTap: () {
            appLocale.value =
                isArabic ? const Locale('en') : const Locale('ar');
          },
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary, width: 1.5),
              borderRadius: BorderRadius.circular(20),
              color: AppColors.primary.withValues(alpha: 0.07),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.language_rounded,
                  size: 15,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 5),
                Text(
                  isArabic ? 'EN' : 'عربي',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
