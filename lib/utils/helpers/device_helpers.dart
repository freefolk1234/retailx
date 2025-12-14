import 'package:flutter/material.dart';

class UDeviceHelper{
  UDeviceHelper._();

  static double getAppBarHeight(){
    return kToolbarHeight;
  }
  static double getScreenWidth(BuildContext context){
    return MediaQuery.of(context).size.width;
  }
  static double getScreenHeight(BuildContext context){
    return MediaQuery.of(context).size.height;
  }
  static double getBottomNavigationBarHeight(){
    return kBottomNavigationBarHeight;

  }






}