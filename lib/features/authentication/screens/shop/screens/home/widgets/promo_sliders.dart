import 'package:carousel_slider/carousel_slider.dart';
import 'package:firesew/features/authentication/controllers/home/home_controller.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../../../common/widgets/image_banner/rounded_image_banner.dart';
import '../../../../../../../utils/constants/images.dart';
import '../../../../../../../utils/constants/sizes.dart';
import 'banners_dot_navigation.dart';

class UPromoSliders extends StatelessWidget {
  const UPromoSliders({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;
    return Column(
      children: [
        CarouselSlider(
          items: [
            URoundedImage(imageUrl: UImages.homeBanner1),
            URoundedImage(imageUrl: UImages.homeBanner2),
            URoundedImage(imageUrl: UImages.homeBanner3),
            URoundedImage(imageUrl: UImages.homeBanner4),
            URoundedImage(imageUrl: UImages.homeBanner5),
            URoundedImage(imageUrl: UImages.homeBanner6),
          ],
          options: CarouselOptions(viewportFraction: 1.0, onPageChanged: (index, reason) => controller.onPageChanged(index)),

        ),
        SizedBox(height: USizes.spaceBtwItems),
        BannerDotNavigation(),
      ],
    );
  }
}
