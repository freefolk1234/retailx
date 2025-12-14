
import 'package:flutter/material.dart';

import '../../../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../../../common/widgets/products/cart/cart_counter_icon.dart';
import '../../../../../../../utils/constants/colors.dart';
import '../../../../../../../utils/constants/texts.dart';

class UHomeAppBar extends StatelessWidget {
  const UHomeAppBar({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return UAppBar(
      title: Column(
        crossAxisAlignment: .start,
        mainAxisAlignment: .start,
        children: [
          ///title
          Text(
            UTexts.homeAppBarTitle,
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: UColors.grey),
          ),

          ///subtitle
          Text(
            UTexts.homeAppBarSubTitle,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(color: UColors.white),
          ),
        ],
      ),

      ///action icon
      actions: [
        UCartCounterIcon(dark: dark),
      ],
    );
  }
}