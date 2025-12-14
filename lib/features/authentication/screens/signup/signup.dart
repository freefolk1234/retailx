import 'package:firesew/common/style/padding.dart';
import 'package:firesew/common/widgets/button/social_buttons.dart';
import 'package:firesew/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:firesew/utils/constants/sizes.dart';
import 'package:firesew/utils/constants/texts.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/login_signup/form_divider.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: .start,
            children: [
              ///Header
              Text(
                UTexts.signUpTitle,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: USizes.spaceBtwSections),

              ///Form
              USignUpForm(),
              SizedBox(height: USizes.spaceBtwSections),

              ///divider
              UFormDivider(title: UTexts.orSignUpWith),
              SizedBox(height: USizes.spaceBtwSections),

              ///social buttons
              USocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
