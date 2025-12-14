import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/device_helpers.dart';
import '../../../utils/helpers/helper_functions.dart';

class UAppBar extends StatelessWidget implements PreferredSize {
  const UAppBar({super.key, this.title,  this.showBackArrow = false, required this.actions, this.leadingOnPressed, this.leadingIcon});
  final Widget? title;
  final bool showBackArrow;
  final List<Widget> actions;
  final IconData? leadingIcon;
  final VoidCallback? leadingOnPressed;
  @override
  Widget build(BuildContext context) {
    bool dark =UHelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: USizes.md),
      child: AppBar(
        automaticallyImplyLeading: false,
        leading: showBackArrow ? IconButton(onPressed:Get.back, icon: Icon(Iconsax.arrow_left, color: dark? UColors.white: UColors.dark,)): leadingIcon != null ? IconButton(onPressed: leadingOnPressed, icon: Icon(leadingIcon)) :null,
        title: title,
        actions: actions,

      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(UDeviceHelper.getAppBarHeight());

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();
}
