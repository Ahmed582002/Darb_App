import 'package:darp_app/core/constants/color.dart';
import 'package:darp_app/core/constants/images.dart';
import 'package:darp_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'core/widgets/custom_button.dart';
import 'core/widgets/custom_text_field.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(AppImages.logo, height: 300),
              CustomTextField(
                label: S.of(context).password,
                hint: "enter your password",
                controller: TextEditingController(),
                isPassword: true,
              ),
              SizedBox(height: 20),
              CustomButton(
                text: S.of(context).create_account,
                icon: Icons.arrow_forward,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
