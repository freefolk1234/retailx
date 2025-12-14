import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class UElevatedButtonTheme{

  UElevatedButtonTheme._();

  static ElevatedButtonThemeData lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: UColors.light,
      backgroundColor: UColors.primary,
      disabledBackgroundColor: UColors.darkerGrey,
      disabledForegroundColor: UColors.buttonDisabled,
      side: const BorderSide(color: UColors.light),
      padding: const EdgeInsets.symmetric(vertical: USizes.buttonHeight),
      textStyle: const TextStyle(fontSize: 16, color: UColors.textWhite, fontWeight: FontWeight.w600),



      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(USizes.buttonRadius)),


    )

  );


  static ElevatedButtonThemeData darkElevatedButtonTheme = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        foregroundColor: UColors.light,
        backgroundColor: UColors.primary,
        disabledBackgroundColor: UColors.darkGrey,
        disabledForegroundColor: UColors.darkerGrey,
        side: const BorderSide(color: UColors.primary),
        padding: const EdgeInsets.symmetric(vertical: USizes.buttonHeight),
        textStyle: const TextStyle(fontSize: 16, color: UColors.textWhite, fontWeight: FontWeight.w600),



        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(USizes.buttonRadius)),


      )

  );

}