import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_strings.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/screens/home/controller/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quoteOfTheDay = controller.getQuoteOfTheDay();
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 43.h),
              Stack(
                children: [
                  Image.asset(
                    kQuoteContainer,
                    height: 171.h,
                  ),
                  Positioned(
                      top: 20.h,
                      left: 21.w,
                      child: Text(
                        'Quote of the Day',
                        style: AppStyles.quoteHeadingTextStyle(),
                      )),
                  Positioned(
                    top: 54.h,
                    left: 21.w,
                    right: 81.w,
                    child: Text(
                      // "${controller.quotes[205]['quote']}",
                      quoteOfTheDay["quote"] ?? "",
                      style: AppStyles.quoteTextStyle().copyWith(height: 1.5.h),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 32.h,
              ),
              Text(
                'Goals',
                style: AppStyles.titleTextStyle(),
              ),
              SizedBox(
                height: 10.h,
              ),
              Obx(() {
                final completedGoals = controller.goalsList
                    .where((goal) =>
                        !goal['isCompleted'].value ||
                        controller.delayedRemovalGoals.contains(goal['id']))
                    .toList();

                if (completedGoals.isEmpty) {
                  return Center(
                    child: Text(
                      "You haven't set any goals yet!",
                      style: AppStyles.normalTextStyle().copyWith(
                        color: kBlackColor,
                        fontSize: 16.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: completedGoals.length,
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemBuilder: (context, i) {
                    return Container(
                      width: 349.w,
                      height: 52.h,
                      padding: const EdgeInsets.all(10),
                      decoration: AppStyles.goalsCheckboxBoxDecoration(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            completedGoals[i]['goal'],
                            style: AppStyles.normalTextStyle(),
                          ),
                          InkWell(
                            onTap: () {
                              controller.updateGoal(
                                completedGoals[i]['id'],
                                !completedGoals[i]['isCompleted'].value,
                              );
                            },
                            child: Container(
                              width: 26.w,
                              height: 24.h,
                              decoration: AppStyles.checkboxBoxDecorations(),
                              child: Obx(() => Center(
                                    child: completedGoals[i]['isCompleted']
                                            .value
                                        ? const CircleAvatar(
                                            backgroundColor: kSecondaryColor,
                                            radius: 8.5,
                                          )
                                        : null,
                                  )),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
              SizedBox(
                height: 16.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'This Month',
                    style: AppStyles.titleTextStyle(),
                  ),
                  InkWell(
                    onTap: () {
                      Get.toNamed(kViewAllScreenRoute);
                    },
                    child: Text(
                      'View All',
                      style: AppStyles.buttonTextStyle()
                          .copyWith(color: kDarkGreyColor, fontSize: 14.sp),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Obx(() {
                if (controller.filteredDetailsList.isEmpty) {
                  return Center(
                    child: Text(
                      "No record found",
                      style: AppStyles.normalTextStyle().copyWith(
                        color: kBlackColor,
                        fontSize: 16.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                }
                return Column(
                  children: [
                    for (int i = 0;
                        i < controller.filteredDetailsList.length;
                        i++) ...[
                      InkWell(
                        onTap: () {
                          Get.toNamed(
                            kDiaryScreenRoute,
                            arguments: {
                              'id': controller.filteredDetailsList[i]['id'],
                              'emotions': controller.filteredDetailsList[i]
                                  ['emotions'],
                              'sleep': controller.filteredDetailsList[i]
                                  ['sleep'],
                              'social': controller.filteredDetailsList[i]
                                  ['social'],
                              'notes': controller.filteredDetailsList[i]
                                  ['notes'],
                              'date': controller.filteredDetailsList[i]['date'],
                              'goals': controller.filteredDetailsList[i]
                                  ['goals'],
                              'dayMood': controller.filteredDetailsList[i]
                                  ['mood']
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
                                controller.filteredDetailsList[i]['avatar'],
                                width: 48.w,
                                height: 46.91.h,
                              ),
                              SizedBox(width: 18.w),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.filteredDetailsList[i]['date'],
                                    style: AppStyles.titleTextStyle()
                                        .copyWith(fontSize: 18.sp),
                                  ),
                                  Text(
                                    controller.filteredDetailsList[i]['mood'],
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
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
