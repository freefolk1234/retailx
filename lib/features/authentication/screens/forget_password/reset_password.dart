import 'package:firesew/common/style/padding.dart';
import 'package:firesew/common/widgets/button/elevated_button.dart';
import 'package:firesew/features/authentication/screens/login/login.dart';
import 'package:firesew/utils/constants/colors.dart';
import 'package:firesew/utils/constants/images.dart';
import 'package:firesew/utils/constants/sizes.dart';
import 'package:firesew/utils/constants/texts.dart';
import 'package:firesew/utils/helpers/device_helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.offAll(LoginScreen()),
            icon: Icon(CupertinoIcons.clear),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              ///image
              Image.asset(
                UImages.mailSentImage,
                height: UDeviceHelper.getScreenWidth(context),
              ),
              SizedBox(height: USizes.spaceBtwItems),

              /// title
              Text(
                UTexts.forgetEmailSendTitle,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: USizes.spaceBtwItems),
              Text(
                "Pankajsorout2018@gmail.com",
                style: Theme.of(context).textTheme.labelLarge,
              ),
              SizedBox(height: USizes.spaceBtwItems),

              ///subtitle
              Text(
                UTexts.forgetEmailSendSubTitle,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              SizedBox(height: USizes.spaceBtwSections),

              ///elevated button
              UElevatedButton(onPresses: () {}, child: Text(UTexts.done)),
              SizedBox(height: USizes.spaceBtwItems),
              TextButton(
                onPressed: () {},
                child: Text(
                  UTexts.resendEmail,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.copyWith(color: UColors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
