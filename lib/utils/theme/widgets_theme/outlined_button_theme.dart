import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';



class UOutlinedButtonTheme {
  UOutlinedButtonTheme._();

  static final OutlinedButtonThemeData lightOutlinedButtonTheme = OutlinedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        foregroundColor: UColors.dark,
          side: const BorderSide(color: UColors.borderPrimary),
          textStyle: const TextStyle(fontSize: 16, color: UColors.black, fontWeight: FontWeight.w600),
        padding: const EdgeInsets.symmetric(vertical: USizes.buttonHeight, horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(USizes.buttonRadius)

      )


  ));


  static final OutlinedButtonThemeData darkOutlinedButtonTheme = OutlinedButtonThemeData(
      style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: UColors.light,
          side: const BorderSide(color: UColors.borderPrimary),
          textStyle: const TextStyle(fontSize: 16, color: UColors.white, fontWeight: FontWeight.w600),
          padding: const EdgeInsets.symmetric(vertical: USizes.buttonHeight, horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(USizes.buttonRadius)

          )


      ));



}