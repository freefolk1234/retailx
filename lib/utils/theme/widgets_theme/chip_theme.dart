import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class UChipTheme{

  UChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(

    disabledColor: UColors.grey.withValues(alpha: 0.5),
    labelStyle: const TextStyle(color:UColors.black),
    selectedColor: UColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    checkmarkColor: UColors.white,

  );
  static ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: UColors.darkerGrey,
    labelStyle: const TextStyle(color:UColors.white),
    selectedColor: UColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    checkmarkColor: UColors.white,

  );





}