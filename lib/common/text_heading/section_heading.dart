import 'package:flutter/material.dart';


class USectionHeading extends StatelessWidget {
  const USectionHeading({
    super.key,
    required this.dark,
    this.textColor,
    required this.title,
    this.bottomTitle = "View All",
    this.onPressed,
  });

  final bool dark;
  final Color? textColor;
  final String title, bottomTitle;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.apply(color: textColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),

        TextButton(onPressed: onPressed, child: Text(bottomTitle)),
      ],
    );
  }
}
