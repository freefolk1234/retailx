import 'package:firesew/features/authentication/controllers/home/home_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerDotNavigation extends StatelessWidget {
  const BannerDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;
    return Obx(
      () => SmoothPageIndicator(
        count: 6,
        effect: ExpandingDotsEffect(dotHeight: 6.0),
        controller: PageController(initialPage: controller.currentIndex.value),
      ),
    );
  }
}
