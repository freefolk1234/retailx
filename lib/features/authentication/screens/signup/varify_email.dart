import 'package:firesew/common/widgets/screens/success_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../common/style/padding.dart';
import '../../../../common/widgets/button/elevated_button.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/images.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/texts.dart';
import '../../../../utils/helpers/device_helpers.dart';
import '../login/login.dart';

class VarifyEmailScreen extends StatelessWidget {
  const VarifyEmailScreen({super.key});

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
                UTexts.varifyEmailTitle,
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
                UTexts.varifyEmailSubTitle,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              SizedBox(height: USizes.spaceBtwSections),

              ///elevated button
              UElevatedButton(
                onPresses: () => Get.to(SuccessScreen(title: UTexts.successScreenTitle, subTitle: UTexts.successScreenSubTitle, image: UImages.accountCreatedImage, onTap: () {  },)),
                child: Text(UTexts.varifyEmailButton),
              ),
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
