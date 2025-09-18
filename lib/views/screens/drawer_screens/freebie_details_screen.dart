import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:mental_h_app/views/screens/drawer_screens/controller/drawer_screen_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../custom_widgets/custom_header.dart';
class FreebieDetailsScreen extends GetView<DrawerScreensController> {
  const FreebieDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Detailed View',
              style: AppStyles.appbarTextStyle(),
            ),
          ],
        ),
        showBackButton: true,
      ),
      backgroundColor: kPrimaryColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              
            ],
          ),
        ),
      ),
    );
  }

  
}