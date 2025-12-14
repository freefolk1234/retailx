import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/images.dart';
import '../../../utils/constants/sizes.dart';

class USocialButtons extends StatelessWidget {
  const USocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        ///google  button
        buildButtons(image: UImages.googleIcon, onPressed: () {}),
        SizedBox(width: USizes.spaceBtwItems),

        ///facebook button
        buildButtons(image: UImages.facebookIcon, onPressed: () {}),
      ],
    );
  }

  ///common method for social buttons used in login screen okay, oye pankaj
  Container buildButtons({
    required String image,
    required VoidCallback onPressed,
  }) {
    final String imagePath = image;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: UColors.grey),
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(onPressed: onPressed, icon: Image.asset(imagePath)),
    );
  }
}
