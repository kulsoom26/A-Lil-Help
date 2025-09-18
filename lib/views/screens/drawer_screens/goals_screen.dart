import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:mental_h_app/views/custom_widgets/custom_button.dart';
import 'package:mental_h_app/views/screens/drawer_screens/controller/drawer_screen_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../custom_widgets/custom_header.dart';

class GoalsScreen extends GetView<DrawerScreensController> {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Goals',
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 54.h),
              Obx(
                () {
                  final completedGoals = controller.goalsList
                      .where((goal) => !goal['isCompleted'].value)
                      .toList();

                  if (completedGoals.isEmpty) {
                    return Center(
                      child: Text(
                        "You have acheived all your goals! You can add new goal",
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
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 16.h),
                    itemBuilder: (context, i) {
                      return Dismissible(
                        key: Key(completedGoals[i]['goal']),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (direction) async {
                          return await showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                backgroundColor: kPrimaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 24.w, vertical: 24.h),
                                title: Text(
                                  'Confirm Deletion',
                                  style: AppStyles.reviewModalTitleTextStyle(),
                                ),
                                content: Text(
                                  'Are you sure you want to delete this goal?',
                                  style: AppStyles.reviewModalLabelTextStyle(),
                                ),
                                actions: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.of(context).pop(false);
                                        },
                                        child: Container(
                                          width: 90.w,
                                          height: 36.h,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                width: 2,
                                                color: kHeadingTextColor),
                                            borderRadius:
                                                BorderRadius.circular(16.r),
                                            color: kWhiteColor,
                                          ),
                                          child: Center(
                                            child: Text(
                                              'No',
                                              style: AppStyles
                                                      .reviewModalButtonTextStyle()
                                                  .copyWith(color: kRedColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          controller.deleteGoal(
                                              completedGoals[i]['id']);
                                        },
                                        child: Container(
                                          width: 90.w,
                                          height: 36.h,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                width: 2,
                                                color: kHeadingTextColor),
                                            borderRadius:
                                                BorderRadius.circular(16.r),
                                            color: kWhiteColor,
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Yes',
                                              style: AppStyles
                                                  .reviewModalButtonTextStyle(),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        background: Container(
                          alignment: Alignment.centerRight,
                          child: const CircleAvatar(
                            backgroundColor: kPrimaryAccentColor,
                            radius: 20,
                            child: Icon(
                              Icons.delete,
                              color: kSecondaryColor,
                            ),
                          ),
                        ),
                        onDismissed: (direction) {
                          // controller.goalsList.removeWhere((goal) =>
                          // goal['goal'] == completedGoals[i]['goal']);
                        },
                        child: Container(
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
                                  controller.updateGoal(completedGoals[i]['id'],
                                      !completedGoals[i]['isCompleted'].value);
                                },
                                child: Container(
                                  width: 26.w,
                                  height: 24.h,
                                  decoration:
                                      AppStyles.checkboxBoxDecorations(),
                                  child: Obx(
                                    () => Center(
                                      child: completedGoals[i]['isCompleted']
                                              .value
                                          ? const CircleAvatar(
                                              backgroundColor: kSecondaryColor,
                                              radius: 8.5,
                                            )
                                          : null,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 15.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(
              () => CustomButton(
                onTap: controller.isActive.value
                    ? () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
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
                                            'Add Goal',
                                            style: AppStyles
                                                .reviewModalTitleTextStyle(),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 32.h),
                                    Text(
                                      'Goal Name',
                                      style:
                                          AppStyles.reviewModalLabelTextStyle(),
                                    ),
                                    SizedBox(height: 8.h),
                                    Container(
                                      width: 349.w,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        border: Border.all(
                                            color: kBlackColor, width: 2.w),
                                      ),
                                      child: TextFormField(
                                        controller:
                                            controller.addGoalController,
                                        maxLines: 1,
                                        style: AppStyles
                                            .reviewModalInputTextStyle(),
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.all(10.w),
                                          border: InputBorder.none,
                                          hintText: "Goal",
                                          hintStyle: AppStyles
                                              .reviewModalInputTextStyle(),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 32.h),
                                    GestureDetector(
                                      onTap: () {
                                        controller.addGoal();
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
                                            'Add Goal',
                                            style: AppStyles
                                                .reviewModalButtonTextStyle(),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Text(
                                      "*Just keep it to 3.",
                                      style:
                                          AppStyles.reviewModalLabelTextStyle()
                                              .copyWith(fontSize: 14.sp),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    : () {},
                title: "+ Goal",
                bgColor: controller.isActive.value
                    ? kSecondaryColor
                    : kSecondaryColor.withOpacity(0.4),
                width: 349.w,
                height: 43.h,
              ),
            ),
            SizedBox(height: 20.h),
            CustomButton(
              onTap: () {
                Get.back();
              },
              title: "Back",
              bgColor: kSecondaryColor,
              width: 349.w,
              height: 43.h,
            ),
          ],
        ),
      ),
    );
  }
}
