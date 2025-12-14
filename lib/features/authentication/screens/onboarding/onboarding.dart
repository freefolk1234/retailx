import 'package:firesew/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:firesew/utils/constants/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/button/elevated_button.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/texts.dart';
import '../../../../utils/helpers/device_helpers.dart';
import '../../controllers/onboarding/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});


  @override
  Widget build(BuildContext context) {

    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
        child: Stack(
          children: [
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.updatePageIndicator,
              children: [
                ///its a gif image, title and subtitles on onboarding screen
                UOnBoardingPages.onBoardPagesFiles(
                  context,
                  UImages.onboarding1Animation,
                  UTexts.onBoardingTitle1,
                  UTexts.onBoardingSubTitle1,
                ),
                UOnBoardingPages.onBoardPagesFiles(
                  context,
                  UImages.onboarding2Animation,
                  UTexts.onBoardingTitle2,
                  UTexts.onBoardingSubTitle2,
                ),
                UOnBoardingPages.onBoardPagesFiles(
                  context,
                  UImages.onboarding3Animation,
                  UTexts.onBoardingTitle3,
                  UTexts.onBoardingSubTitle3,
                ),
              ],
            ),

            /// this is smooth page indicator and its method is in onboarding screen in onboarding_page.dart
            onBoardingNavigation(context),

            ///elevated button
            Positioned(
              left: 0,
              right: 0,
              bottom: USizes.spaceBtwItems,
              child: UElevatedButton(onPresses: controller.nextPage, child: Obx(()=>  Text(controller.currentIndex.value ==2 ? 'GetStarted':"Next"))),
            ),

            ///skip text button

            Obx(
                ()=> controller.currentIndex.value ==2 ? Container():Positioned(
                  top:  UDeviceHelper.getAppBarHeight(),
                right: 0,
                  child: TextButton(onPressed:controller.skipPage, child: Text("Skip", style: Theme.of(context).textTheme.labelMedium,))),
            ),
          ],
        ),
      ),
    );
  }
}
