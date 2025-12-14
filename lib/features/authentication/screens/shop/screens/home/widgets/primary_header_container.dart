import 'package:firesew/common/costom_shapes/rounded_edges_container.dart';
import 'package:firesew/utils/constants/sizes.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../../../common/costom_shapes/circular_container.dart';
import '../../../../../../../utils/constants/colors.dart';
import '../../../../../../../utils/helpers/device_helpers.dart';

class UPrimaryHeaderContainer extends StatelessWidget {
  const  UPrimaryHeaderContainer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return URoundedEdgesContainer(
      child: Container(
        color: UColors.primary,

        height:USizes.primaryHeaderHeight,

        child: Stack(
          children: [
            Positioned(
              top: -150,
              right: -160,
              child: UCircleContainer(
                height: USizes.primaryHeaderHeight,
                width: USizes.primaryHeaderHeight,
                backgroundColor: UColors.white.withValues(alpha: 0.1),
                //radius: 500,
              ),
            ),
            Positioned(
              top: 50,
              right: -250,
              child: UCircleContainer(
                height:USizes.primaryHeaderHeight,
                width:USizes.primaryHeaderHeight,
                backgroundColor: UColors.white.withValues(alpha: 0.1),
              //  radius: 500,
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
