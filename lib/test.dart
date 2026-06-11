import 'package:darp_app/core/constants/color.dart';
import 'package:darp_app/core/constants/images.dart';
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(AppImages.logo, height: 300),
            CustomTextField(
              label: "Password",
              hint: "Min. 8 characters",
              controller: TextEditingController(),
              isPassword: true,
            ),
            SizedBox(height: 20),
            CustomButton(
              text: "Create Account",
              icon: Icons.arrow_forward,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
