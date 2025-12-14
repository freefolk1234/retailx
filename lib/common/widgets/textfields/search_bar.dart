import 'package:firesew/common/style/shadow.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/texts.dart';
import '../../../utils/helpers/helper_functions.dart';

class USearchBar extends StatelessWidget {
  const USearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool dark = UHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: 0,
      left: USizes.spaceBtwSections,
      right: USizes.spaceBtwSections,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: USizes.md),



        height: USizes.searchBarHeight,
        decoration: BoxDecoration(
            boxShadow: UShadow.searchBarShadow,




            color: dark? UColors.light: UColors.dark,

            borderRadius: BorderRadius.circular(USizes.borderRadiusLg)
        ),
        child: Row(
          children: [
            Icon(Iconsax.search_normal, color: UColors.grey),
            SizedBox(width: USizes.spaceBtwItems),
            Text(UTexts.searchBarTitle,style: Theme.of(context).textTheme.bodySmall)
          ],
        ),


      ),
    );
  }
}