import 'package:firesew/common/style/padding.dart';
import 'package:firesew/features/authentication/screens/login/widgets/login_form.dart';
import 'package:firesew/features/authentication/screens/login/widgets/login_header.dart';
import 'package:firesew/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/button/social_buttons.dart';
import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../utils/constants/texts.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        scrollDirection: .vertical,
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .start,
            children: [
              ///header
              ///title and subtitle
              ULoginHeader(),
              SizedBox(height: USizes.spaceBtwSections),
        
              ///forms
              ULoginForm(),
        
              SizedBox(height: USizes.spaceBtwSections),
        
              ///divider
              UFormDivider(title: UTexts.loginDivider),
        
              ///footer and social buttons
              SizedBox(height: USizes.spaceBtwSections),
              USocialButtons(),



            ],
          ),
        ),
      ),
    );
  }
}
