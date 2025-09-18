import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/utils/app_strings.dart';
import 'package:mental_h_app/utils/app_styles.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: kDrawerBgColor,
      shape: const RoundedRectangleBorder(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
            onTap: (){
              Get.toNamed(kGoalsScreenRoute);
            },
            child: Padding(
              padding: EdgeInsets.only(left: 24.w),
              child: Row(
                
                children: [
                  Image.asset(kGoalsIcon, width: 19.w, height: 19.h,),
                  SizedBox(width: 12.w,),
                  Text('Goals', style: AppStyles.drawerTextStyle(),)
                ],
              ),
            ),
          ),
          SizedBox(height: 5.h,),
          Divider(
            thickness: 2.h,
            color: kBlackColor,
          ),
          SizedBox(height: 5.h,),
          InkWell(
            onTap: (){
              Get.toNamed(kManagementScreenRoute);
            },
            child: Padding(
              padding: EdgeInsets.only(left: 24.w),
              child: Row(
                
                children: [
                  Image.asset(kManagementIcon, width: 19.w, height: 19.h,),
                  SizedBox(width: 12.w,),
                  Text('Completed Goals', style: AppStyles.drawerTextStyle(),)
                ],
              ),
            ),
          ),
          SizedBox(height: 5.h,),
          Divider(
            thickness: 2.h,
            color: kBlackColor,
          ),
          SizedBox(height: 5.h,),
          InkWell(
            onTap: (){
              Get.toNamed(kInformationScreenRoute);
            },
            child: Padding(
              padding: EdgeInsets.only(left: 24.w),
              child: Row(
                
                children: [
                  Image.asset(kInformationIcon, width: 22.w, height: 22.h,),
                  SizedBox(width: 12.w,),
                  Text('Freebie Vault', style: AppStyles.drawerTextStyle(),)
                ],
              ),
            ),
          ),
          SizedBox(height: 63.h,),
          InkWell(
            onTap: (){
              Scaffold.of(context).closeDrawer();
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 88.w),
              child: Row(
                
                children: [
                  const CircleAvatar(
                    radius: 12.5,
                    backgroundColor: kBlackColor,
                    child: Center(
                      child: Icon(Icons.keyboard_arrow_left, color: kWhiteColor,),
                    ),
                  ),
                  SizedBox(width: 12.w,),
                  Text('Back', style: AppStyles.drawerTextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 18.sp),)
                ],
              ),
            ),
          ),
        ],
      )
    );
  }
}
