import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/screens/home/controller/home_controller.dart';
import '../../../utils/app_strings.dart';
import '../../custom_widgets/custom_header.dart';
class AllDiaryContent extends GetView<HomeController> {
  const AllDiaryContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: controller.decrementMonth,
              child: const CircleAvatar(
                backgroundColor: kSecondaryColor,
                radius: 12.5,
                child: Center(
                  child: Icon(Icons.keyboard_arrow_left),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Obx(() => Text(
                  DateFormat('MMMM').format(controller.selectedDate.value),
                  style: AppStyles.appBarDateTextStyle(),
                )),
            SizedBox(width: 15.w),
            InkWell(
              onTap: controller.incrementMonth,
              child: const CircleAvatar(
                backgroundColor: kSecondaryColor,
                radius: 12.5,
                child: Center(
                  child: Icon(Icons.keyboard_arrow_right),
                ),
              ),
            ),
          ],
        ),
        showBackButton: true,
      ),
      backgroundColor: kWhiteColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 30.h),
          child: Obx(() => Column(
                children: [
                  for (int i = 0;
                      i < controller.filteredDetailList.length;
                      i++) ...[
                    InkWell(
                      onTap: () {
                        Get.toNamed(
                          kDiaryScreenRoute,
                          arguments: {
                            'id':controller.filteredDetailList[i]
                                  ['id'],
                            'emotions': controller.filteredDetailList[i]
                                  ['emotions'],
                              'sleep': controller.filteredDetailList[i]
                                  ['sleep'],
                              'social': controller.filteredDetailList[i]
                                  ['social'],
                              'notes': controller.filteredDetailList[i]['notes'],
                              'date': controller.filteredDetailList[i]['date'],
                              'goals': controller.filteredDetailList[i]['goals'],
                              'dayMood': controller.filteredDetailList[i]['mood']
                          },
                        );
                      },
                      child: Container(
                          width: 349.w,
                          height: 111.h,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: AppStyles.goalsShadowBoxDecoration(),
                          child: Row(
                            children: [
                              Image.asset(
                                controller.filteredDetailList[i]['avatar'],
                                width: 48.w,
                                height: 46.91.h,
                              ),
                              SizedBox(width: 18.w),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.filteredDetailList[i]['date'],
                                    style: AppStyles.titleTextStyle()
                                        .copyWith(fontSize: 18.sp),
                                  ),
                                  Text(
                                    controller.filteredDetailList[i]
                                        ['mood'],
                                    style: AppStyles.titleTextStyle(),
                                  ),
                                  SizedBox(height: 10.h),
                                  Row(
                                    children: [
                                      Text(
                                        'Check it out',
                                        style: AppStyles.lightPurpleTextStyle(),
                                      ),
                                      SizedBox(width: 15.w),
                                      const Icon(
                                        Icons.arrow_forward,
                                        color: kSecondaryAccentColor,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                ],
              )),
        ),
      ),
    );
  }

  
}