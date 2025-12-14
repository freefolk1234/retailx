import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
//

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/device_helpers.dart';
import '../../../controllers/onboarding/onboarding_controller.dart';

class UOnBoardingPages {
  UOnBoardingPages._();

  static Padding onBoardPagesFiles(
    BuildContext context,
    String image,
    String title,
    String subtitle,
  ) {
    return Padding(
      padding: EdgeInsets.only(top: UDeviceHelper.getAppBarHeight()),
      child: Column(
        children: [
          Image.asset(image),
          Text(title, style: Theme.of(context).textTheme.headlineLarge),
          SizedBox(height: USizes.xs),
          Text(subtitle, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

Positioned onBoardingNavigation(BuildContext context) {
  final controller = OnBoardingController.instance;
  return Positioned(
    right: UDeviceHelper.getScreenWidth(context) / 3,
    left: UDeviceHelper.getScreenWidth(context) / 3,
    bottom: UDeviceHelper.getBottomNavigationBarHeight() * 5,
    child: SmoothPageIndicator(
      controller: controller.pageController,
      onDotClicked: controller.dotNavigationClick,
      count: 3,
      effect: ExpandingDotsEffect(dotHeight: 6),
    ),
  );
}
