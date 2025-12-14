import 'package:firesew/common/style/padding.dart';
import 'package:firesew/common/widgets/button/elevated_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/texts.dart';
import '../../../utils/helpers/device_helpers.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.title, required this.subTitle, required this.image, required this.onTap});
  final String title, subTitle,image;
  final VoidCallback onTap;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false,),


      body: SingleChildScrollView(
        child: Padding(
          padding:UPadding.screenPadding,
          child: Column(

            children: [
              Image.asset(
                 image,
                 height: UDeviceHelper.getScreenWidth(context)*0.6,
          ),

              /// title
              Text(
                title,
                style: Theme.of(context).textTheme.headlineLarge,textAlign: TextAlign.center,
              ),
              SizedBox(height: USizes.spaceBtwItems),
              Text(
               subTitle,
                style: Theme.of(context).textTheme.bodySmall,textAlign: TextAlign.center,
              ),
              SizedBox(height: USizes.spaceBtwSections),
              UElevatedButton(onPresses: (){}, child: Text(UTexts.continueButton))

               ])
          ),
        ),
      );

  }
}
