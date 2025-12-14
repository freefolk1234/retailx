import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';

class UCircleContainer extends StatelessWidget {
  const UCircleContainer({
    super.key,

    this.height =400,
    this.width = 400,

    this.padding,
    this.margin,
    this.backgroundColor = UColors.white,this.child
  });
  final Widget? child;
  final double height, width;
  final Color backgroundColor;
  final EdgeInsetsGeometry? padding, margin;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(1000),
      ),
      child: child,
    );
  }
}

///UDeviceHelper.getScreenHeight(context) * 0.4,
///UDeviceHelper.getScreenHeight(context) * 0.4
