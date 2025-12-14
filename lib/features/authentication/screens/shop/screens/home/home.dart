import 'package:firesew/common/style/shadow.dart';
import 'package:firesew/features/authentication/screens/shop/screens/home/widgets/home_appbar.dart';
import 'package:firesew/features/authentication/screens/shop/screens/home/widgets/home_categories.dart';
import 'package:firesew/features/authentication/screens/shop/screens/home/widgets/primary_header_container.dart';
import 'package:firesew/features/authentication/screens/shop/screens/home/widgets/promo_sliders.dart';
import 'package:firesew/utils/constants/colors.dart';
import 'package:firesew/utils/constants/sizes.dart';
import 'package:firesew/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../../../common/text_heading/section_heading.dart';
import '../../../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../../../common/widgets/textfields/search_bar.dart';
import '../../../../controllers/home/home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    final dark = UHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// upper part
            Stack(
              children: [
                ///total height +10 so the extra bottom container can be built in which we are gonna make searchbar
                SizedBox(height: USizes.primaryHeaderHeight + 10),
        
                /// primary header container
                UPrimaryHeaderContainer(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      UHomeAppBar(dark: dark),
                      SizedBox(height: USizes.spaceBtwSections),
                      UHomeCategories(),
                    ],
                  ),
                ),
                USearchBar(),
              ],
            ),
            SizedBox(height: USizes.spaceBtwItems),
        
            /// lower part
            Padding(
              padding: const EdgeInsets.all(USizes.defaultSpace),
              child: Column(
                children: [
                  UPromoSliders(),
                  SizedBox(height: USizes.spaceBtwItems),
        
                  ///section heading
                  USectionHeading(
                    dark: dark,
                    title: "Popular Products",
                    onPressed: () {},
                  ),
                  SizedBox(height: USizes.spaceBtwItems),
                  UProductCardVertical(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


