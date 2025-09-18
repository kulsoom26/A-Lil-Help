import 'package:flutter/material.dart';
import 'package:mental_h_app/utils/app_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.onTap,
      required this.title,
      required this.bgColor,
      required this.width,
      required this.height});
  final VoidCallback onTap;
  final String title;
  final Color bgColor;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: AppStyles.buttonBoxDecoration().copyWith(color: bgColor),
        child: Center(
          child: Text(title, style: AppStyles.buttonTextStyle(),),
        ),
      ));
  }
}
