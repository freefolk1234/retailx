import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../screens/login/login.dart';

class OnBoardingController extends GetxController{

  static OnBoardingController get instance =>Get.find();

  ///variables

  final pageController = PageController();

  RxInt currentIndex = 0.obs;

  ///update current index when page scroll

  void updatePageIndicator(index){
    currentIndex.value = index;

  }

  ///jump to specific dot selected page

  void dotNavigationClick(index){
    currentIndex.value = index;
    pageController.jumpToPage(index);


  }
  /// update current index when jump to next page
   void nextPage(){

    if(currentIndex.value == 2){
      Get.offAll(()=> LoginScreen());
      return;

    }
    currentIndex.value = currentIndex.value + 1;
    pageController.jumpToPage(currentIndex.value);


   }

///update current index when jump to last page
  void skipPage(){
    currentIndex.value =2;
    pageController.jumpToPage(currentIndex.value);

  }




}
