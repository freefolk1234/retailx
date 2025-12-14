

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';

class UCartCounterIcon extends StatelessWidget {
  const UCartCounterIcon({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ///appbar shopping bag icon
        IconButton(
          onPressed: () {},
          icon: Icon(Iconsax.shopping_bag, color: UColors.white),
        ),
        Positioned(
          right: 8.0,
          ///appbar shopping bag cart icon counter container
          child: Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(color:  dark? UColors.dark: UColors.white,

              shape: BoxShape.circle,
            ),
            child: Center(child: Text("2", style:  Theme.of(context).textTheme.labelLarge!.apply(fontSizeFactor: 0.8, color: dark? UColors.white: UColors.dark),)),
          ),
        ),
      ],
    );
  }
}