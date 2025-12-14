import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../../costom_shapes/circular_container.dart';

class UVerticalImageText extends StatelessWidget {

  const UVerticalImageText({
    super.key,
    required this.title,
    required this.imagePath,
    required this.textColor,
    this.backgroundColor,
    this.onTap,
  });
  final String title;

  final String imagePath;
  final Color textColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    bool dark = UHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          /// circular image
          UCircleContainer(
            padding: EdgeInsets.all(USizes.sm),
            height: 56,
            width: 56,
            backgroundColor:dark? UColors.white: UColors.dark,
            child: Image.asset(imagePath),
          ),
          SizedBox(height: USizes.spaceBtwItems),
          SizedBox(
            width: 55, // Better width
            child: Text(
              title,
              maxLines: 1, // allow wrapping
              softWrap: true,
              overflow: TextOverflow.ellipsis,
             textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .apply(color: textColor),
            ),
          )

        ],
      ),
    );
  }
}

// SizedBox(
// width: 55,
//
// ///title
// child: Text(
// title,
// style: Theme.of(
// context,
// ).textTheme.labelMedium!.apply(color: textColor),
//
// overflow: TextOverflow.ellipsis,
// textAlign: TextAlign.center,
// ),
// ),
