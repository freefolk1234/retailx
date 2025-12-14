import 'package:firesew/common/style/padding.dart';
import 'package:firesew/common/widgets/button/elevated_button.dart';
import 'package:firesew/features/authentication/screens/forget_password/reset_password.dart';

import 'package:firesew/utils/constants/sizes.dart';
import 'package:firesew/utils/constants/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            mainAxisAlignment: .start,
            crossAxisAlignment: .start,
            children: [
              ///header
              ///title text
              Text(
                UTexts.forgetPasswordTitle,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: USizes.spaceBtwItems),
              Text(
                UTexts.forgetPasswordSubTitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: USizes.spaceBtwSections * 2),

              /// email form field
              Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.direct_right),
                      labelText: UTexts.email,
                    ),
                  ),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// submit button
                  UElevatedButton(
                    onPresses: () => Get.to(ResetPasswordScreen()),
                    child: Text(UTexts.buttonTitle),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
