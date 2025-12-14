import 'package:firesew/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class UAppBarTheme{

  UAppBarTheme._();
static const lightAppBarTheme = AppBarTheme(
  elevation: 0,
  centerTitle: false,
  scrolledUnderElevation: 0,
  backgroundColor: Colors.transparent,
  surfaceTintColor: Colors.transparent,
  iconTheme: IconThemeData(color: UColors.black, size: USizes.iconMd),
  actionsIconTheme: IconThemeData(color: UColors.black, size: USizes.iconMd),
 titleTextStyle: TextStyle(color: UColors.black, fontSize: 18, fontWeight: FontWeight.w600),

);

static const darkAppBarTheme = AppBarTheme(
  elevation: 0,
  centerTitle: false,
  scrolledUnderElevation: 0,
  backgroundColor: Colors.transparent,
  surfaceTintColor: Colors.transparent,
  iconTheme: IconThemeData(color: UColors.black, size: USizes.iconMd),
  actionsIconTheme: IconThemeData(color: UColors.white, size: USizes.iconMd),
  titleTextStyle: TextStyle(color: UColors.black,fontSize: 18, fontWeight: FontWeight.w600),


);
}
