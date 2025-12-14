
import 'package:firesew/features/authentication/screens/signup/widgets/privacy_policy_checkbox.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/button/elevated_button.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/texts.dart';
import '../varify_email.dart';

class USignUpForm extends StatelessWidget {
  const USignUpForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ///first name and last name
        Row(
          children: [
            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Iconsax.user),
                  labelText: "First Name",
                ),
              ),
            ),
            SizedBox(width: USizes.md),
            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Iconsax.user),
                  labelText: "Last Name",
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: USizes.md),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Iconsax.direct_right),
            labelText: UTexts.email,
          ),
        ),
        SizedBox(height: USizes.md),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Iconsax.call),
            labelText: UTexts.phoneNumber,
          ),
        ),
        SizedBox(height: USizes.md),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Iconsax.password_check),
            labelText: UTexts.password,
          ),
        ),
        ///privacy policy and terms and conditions
        UPrivacyPolicyCheckbox(),

        SizedBox(height: USizes.spaceBtwItems,),

        UElevatedButton(onPresses: ()=> Get.to(VarifyEmailScreen()), child: Text("Create Account")),


      ],
    );
  }
}


