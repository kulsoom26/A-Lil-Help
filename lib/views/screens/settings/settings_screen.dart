import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mental_h_app/services/auth_service.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/screens/settings/controller/settings_controller.dart';

import '../../../utils/app_strings.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 58.h,
              ),
              Container(
                width: 369.w,
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                height: 299.h,
                decoration: AppStyles.chartBoxDecoration()
                    .copyWith(borderRadius: BorderRadius.circular(8.r)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            int rating = 3;

                            return StatefulBuilder(
                              builder: (context, setState) => AlertDialog(
                                backgroundColor: kPrimaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 24.w, vertical: 24.h),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Stack(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            Get.back();
                                          },
                                          child: CircleAvatar(
                                            backgroundColor: kBlackColor,
                                            radius: 20.r,
                                            child: const Center(
                                              child: Icon(Icons.close,
                                                  color: kWhiteColor),
                                            ),
                                          ),
                                        ),
                                        Center(
                                          child: Text(
                                            'Review',
                                            style: AppStyles
                                                .reviewModalTitleTextStyle(),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 24.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: List.generate(5, (index) {
                                        return IconButton(
                                          icon: Icon(
                                            Icons.star,
                                            color: index < rating
                                                ? kAmberColor
                                                : const Color(0xFFE9EBED),
                                            size: 30.0,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              rating = index + 1;
                                            });
                                          },
                                        );
                                      }),
                                    ),
                                    SizedBox(height: 32.h),
                                    Text(
                                      'Detail Review',
                                      style:
                                          AppStyles.reviewModalLabelTextStyle(),
                                    ),
                                    SizedBox(height: 8.h),
                                    Container(
                                      width: 349.w,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(24.r),
                                        border: Border.all(
                                            color: kBlackColor, width: 2.w),
                                      ),
                                      child: TextFormField(
                                        controller: controller.review,
                                        maxLines: 6,
                                        style: AppStyles
                                            .reviewModalInputTextStyle(),
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.all(10.w),
                                          border: InputBorder.none,
                                          hintText: "Write here...",
                                          hintStyle: AppStyles
                                              .reviewModalInputTextStyle(),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 32.h),
                                    GestureDetector(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: Container(
                                        width: 327.w,
                                        height: 56.h,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              width: 2,
                                              color: kHeadingTextColor),
                                          borderRadius:
                                              BorderRadius.circular(16.r),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Give Review',
                                            style: AppStyles
                                                .reviewModalButtonTextStyle(),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Row(
                          children: [
                            Image.asset(
                              kRate,
                              width: 21.w,
                              height: 21.h,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Rate on App Store',
                              style: AppStyles.settingsTextStyle(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Image.asset(
                            kShare,
                            width: 21.w,
                            height: 21.h,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Share with a friend',
                            style: AppStyles.settingsTextStyle(),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Image.asset(
                            kPrivacy,
                            width: 21.w,
                            height: 21.h,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Privacy Policy',
                            style: AppStyles.settingsTextStyle(),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Image.asset(
                            kTerms,
                            width: 21.w,
                            height: 21.h,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Terms of Use',
                            style: AppStyles.settingsTextStyle(),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        await GetStorage().erase();

                        Get.offAllNamed(kLoginScreenRoute);
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Row(
                          children: [
                            const Icon(Icons.logout),
                            SizedBox(width: 8.w),
                            Text(
                              'Logout',
                              style: AppStyles.settingsTextStyle(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              backgroundColor: kPrimaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 24.w, vertical: 24.h),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          Get.back();
                                        },
                                        child: CircleAvatar(
                                          backgroundColor: kBlackColor,
                                          radius: 10.r,
                                          child: Center(
                                            child: Icon(Icons.close,
                                                size: 15.sp,
                                                color: kWhiteColor),
                                          ),
                                        ),
                                      ),
                                      Center(
                                        child: Text(
                                          'Confirm Delete?',
                                          style: AppStyles
                                              .reviewModalTitleTextStyle(),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 24.h),
                                  Text(
                                    'This action is irreversible. Once done, you will not be able to recover your account.',
                                    style:
                                        AppStyles.reviewModalLabelTextStyle(),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 32.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () {
                                            Get.back();
                                          },
                                          child: Container(
                                            height: 56.h,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  width: 2,
                                                  color: kHeadingTextColor),
                                              borderRadius:
                                                  BorderRadius.circular(16.r),
                                            ),
                                            child: Center(
                                              child: Text(
                                                'Cancel',
                                                style: AppStyles
                                                    .reviewModalButtonTextStyle(),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 16.w),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () async {
                                            AuthService service = AuthService();
                                            await service.deleteAccount();
                                            await GetStorage().erase();

                                            Get.offAllNamed(kLoginScreenRoute);
                                          },
                                          child: Container(
                                            height: 56.h,
                                            decoration: BoxDecoration(
                                              color: kSecondaryColor,
                                              borderRadius:
                                                  BorderRadius.circular(16.r),
                                            ),
                                            child: Center(
                                              child: Text(
                                                'Delete',
                                                style: AppStyles
                                                        .reviewModalButtonTextStyle()
                                                    .copyWith(
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_forever_outlined,
                              size: 24.sp,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Delete Account',
                              style: AppStyles.settingsTextStyle(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 40.h,
              )
            ],
          ),
        ),
      ),
    );
  }
}
