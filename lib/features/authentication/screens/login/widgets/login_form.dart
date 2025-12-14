import 'package:firesew/features/authentication/screens/signup/signup.dart';
import 'package:firesew/navigation_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/button/elevated_button.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/texts.dart';
import '../../../../../utils/helpers/device_helpers.dart';
import '../../forget_password/forget_password.dart';


class ULoginForm extends StatelessWidget {
  const ULoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    //final dark = UHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        ///email field
        TextFormField(
          decoration: InputDecoration(
     prefixIcon: Icon(Iconsax.direct_right),
            labelText: UTexts.loginEmail,
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: USizes.spaceBtwInputFields),

        ///passwordField
        TextFormField(
          decoration: InputDecoration(
           prefixIcon:  Icon(Iconsax.password_check),
            suffixIcon: Icon(Iconsax.eye),
            labelText: UTexts.loginPassword,
            border: OutlineInputBorder(),
          ),
        ),

        SizedBox(height: USizes.spaceBtwInputFields / 2),

        ///remember me and forget password
        Row(
          children: [
            ///checkbox
            Checkbox(value: true, onChanged: (value) {}),

            /// remember me
            Text(
              UTexts.loginRememberMe,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Spacer(),

            ///forget password
            TextButton(
              onPressed: () => Get.to(ForgetPasswordScreen()),
              child: Text(
                UTexts.loginForgetPassword,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
        SizedBox(height: USizes.spaceBtwSections),

        Column(
          children: [
            ///elevated button
            UElevatedButton(onPresses: ()=> Get.to(()=> NavigationMenu()), child: Text("Sign In")),
            SizedBox(height: USizes.spaceBtwInputFields),

            SizedBox(
              width: UDeviceHelper.getScreenWidth(context),
              child: OutlinedButton(
                onPressed: () => Get.to(SignupScreen()),

                child: Text("Create Account"),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
