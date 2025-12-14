import 'package:firesew/common/costom_shapes/rounded_container.dart';
import 'package:firesew/utils/constants/colors.dart';
import 'package:firesew/utils/constants/images.dart';
import 'package:firesew/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../style/shadow.dart';

class UProductCardVertical extends StatelessWidget {
  const UProductCardVertical({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);

    return Container(
      width: 180,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: dark? UColors.white: UColors.darkGrey,
        boxShadow:[BoxShadow(
          color: UColors.darkGrey.withValues(alpha: 0.1),
          blurRadius: 50,
          offset: Offset(0, 2)
        )],
        borderRadius: BorderRadius.circular(
          USizes.productImageRadius,
        ),
      ),
      child: Column(
        children: [
          URoundedContainer(
            width: 180,
              padding: const EdgeInsets.all(USizes.md),
            backgroundColor: dark? UColors.light: UColors.dark,
            child: Stack(
              children: [
      Image(image: AssetImage(UImages.product1Image))
              ],
            ),

          )
        ],
      ),
    );
  }
}