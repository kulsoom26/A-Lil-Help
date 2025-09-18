import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_images.dart';
import '../../utils/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final bool showBackButton;
  final Color? backgroundColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: kSecondaryColor2,
      surfaceTintColor: kSecondaryColor2,
      elevation: 0,
      leading: Padding(
        padding: EdgeInsets.only(left: 10.5.w, bottom: 12.h, top: 18.h),
        child: showBackButton? GestureDetector(
          onTap: (){
            Get.back();
          },
          child: Icon(
            Icons.keyboard_arrow_left,
            size: 35.w,
            color: kSecondaryColor,
          ),
        ) : GestureDetector(
          onTap: (){
            Scaffold.of(context).openDrawer();
          },
          child: Image.asset(
            kMenuIcon,
            width: 34.w,
            height: 34.h,
          ),
        ),
      ),
      
      centerTitle: true,
      title: title,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: Image.asset(
            kPurpleMonster,
            width: 37.29,
            height: 40.h,
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(64.h);
}
