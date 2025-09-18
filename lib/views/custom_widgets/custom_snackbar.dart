import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';

void showCustomSnackbar(String title, String message,
    {Color backgroundColor = Colors.redAccent}) {
  Get.snackbar(
    title,
    message,
    backgroundColor: backgroundColor,
    colorText: kBlackColor,
    borderRadius: 8,
    margin: const EdgeInsets.all(10),
    padding: const EdgeInsets.all(10),
    duration: const Duration(seconds: 3),
    isDismissible: true,
  );
}