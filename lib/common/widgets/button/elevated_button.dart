
import 'package:firesew/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';


class UElevatedButton extends StatelessWidget {
  const UElevatedButton({
    super.key, required this.onPresses, required this.child,
  });
  final VoidCallback onPresses;
  final Widget child;

  @override
  Widget build(BuildContext context) {
  return SizedBox(
    width: UDeviceHelper.getScreenWidth(context),
    child: ElevatedButton(onPressed: onPresses, child: child),
  );

  }
}
