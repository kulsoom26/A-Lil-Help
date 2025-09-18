import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:mental_h_app/views/screens/play/controller/play_controller.dart';

class PlayScreen extends GetView<PlayController> {
  const PlayScreen({super.key});

  void _showMonsterSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
            width: 305.w,
            height: 400.h,
            decoration: BoxDecoration(
              color: kModalColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: GridView.builder(
                itemCount: controller.monsterList.length,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8.w,
                  mainAxisSpacing: 8.h,
                ),
                itemBuilder: (context, index) {
                  final monster = controller.monsterList[index];
                  bool isSelectableMonster =
                      monster['image'] == kPurpleMonster ||
                          monster['image'] == kYellowMonster;

                  return Opacity(
                    opacity: isSelectableMonster ? 1.0 : 0.3,
                    child: InkWell(
                      onTap: isSelectableMonster
                          ? () {
                              controller.initialMonster.value =
                                  monster['image'];
                              controller.centerMonster.value = monster['image'];
                              Get.back();
                            }
                          : null,
                      child: Image.asset(
                        monster['image'],
                        width: 43.w,
                        height: 40.h,
                      ),
                    ),
                  );
                }),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              kPlayBg,
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(right: 26.w, top: 19.h),
                child: GestureDetector(
                  onTap: () {
                    _showMonsterSelectionDialog(context);
                  },
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Obx(() => Image.asset(
                          controller.initialMonster.value,
                          width: 56.w,
                          height: 53.h,
                        )),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 19.w),
                child: GestureDetector(
                  onTap: () {
                    _showMonsterSelectionDialog(context);
                  },
                  child: Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        'Choose Monster',
                        style: AppStyles.characterNameTextStyle(),
                      )),
                ),
              ),
              SizedBox(height: 102.h),
              Obx(() => Image.asset(
                    controller.centerMonster.value,
                    width: controller.centerMonster.value == kPurpleMonster ||
                            controller.centerMonster.value == kYellowMonster
                        ? 238.w
                        : controller.centerMonster.value == kNoMonster
                            ? 238.w
                            : (controller.centerMonster.value == kYellowAppleMonster ||
                            controller.centerMonster.value == kYellowBobaMonster || controller.centerMonster.value ==kYellowBrocolliMonster || controller.centerMonster.value == kYellowCarrotMonster
                            || controller.centerMonster.value == kYellowCookieMonster || controller.centerMonster.value == kYellowDumplingMonster || controller.centerMonster.value == kYellowPizzaMonster 
                            || controller.centerMonster.value == kYellowWaterMonster || controller.centerMonster.value ==kYellowSaladMonster) ? 275.w:
                            650.w,
                  )),
                  //  glemailstuff@gmail.com and the pw is Password1
            ],
          ),
          Positioned(
            bottom: 50.h,
            left: 0,
            right: 0,
            child: Container(
              width: Get.width,
              height: 114.h,
              decoration: BoxDecoration(
                color: kWhiteColor,
                border: Border(
                  top: BorderSide(
                    color: kBlackColor,
                    width: 2.w,
                  ),
                  bottom: BorderSide(
                    color: kBlackColor,
                    width: 2.w,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Obx(() => ListView.builder(
                          controller: controller.foodScrollController,
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.foodList.length,
                          itemBuilder: (context, index) {
                            final food = controller.foodList[index];
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 27.h),
                              child: SizedBox(
                                height: 55.h,
                                width: 57.w,
                                child: Stack(
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        if (controller.centerMonster.value ==
                                            kPurpleMonster) {
                                          final food =
                                              controller.foodList[index];
                                          String newMonster;
                                          if (food['image'] == kCookie) {
                                            newMonster = kCookieMonster;
                                          } else if (food['image'] ==
                                              kBrocolli) {
                                            newMonster = kBrocolliMonster;
                                          } else if (food['image'] == kCarrot) {
                                            newMonster = kCarrotMonster;
                                          } else if (food['image'] == kApple) {
                                            newMonster = kAppleMonster;
                                          } else if (food['image'] == kPizza) {
                                            newMonster = kPizzaMonster;
                                          } else if (food['image'] == kWater) {
                                            newMonster = kWaterMonster;
                                          } else if (food['image'] == kBoba) {
                                            newMonster = kBobaMonster;
                                          } else if (food['image'] ==
                                              kDumpling) {
                                            newMonster = kDumplingMonster;
                                          } else if (food['image'] == kSalad) {
                                            newMonster = kSaladMonster;
                                          } else {
                                            newMonster = kPurpleMonster;
                                          }
                                          if (food['qty'].value > 0) {
                                            controller.centerMonster.value =
                                                newMonster;
                                            food['qty'].value--;
                                            await Future.delayed(
                                                const Duration(seconds: 2));
                                            controller.centerMonster.value =
                                                kPurpleMonster;
                                          }
                                        }
                                        if (controller.centerMonster.value ==
                                            kYellowMonster) {
                                          final food =
                                              controller.foodList[index];
                                          String newMonster;
                                          if (food['image'] == kCookie) {
                                            newMonster = kYellowCookieMonster;
                                          } else if (food['image'] ==
                                              kBrocolli) {
                                            newMonster = kYellowBrocolliMonster;
                                          } else if (food['image'] == kCarrot) {
                                            newMonster = kYellowCarrotMonster;
                                          } else if (food['image'] == kApple) {
                                            newMonster = kYellowAppleMonster;
                                          } else if (food['image'] == kPizza) {
                                            newMonster = kYellowPizzaMonster;
                                          } else if (food['image'] == kWater) {
                                            newMonster = kYellowWaterMonster;
                                          } else if (food['image'] == kBoba) {
                                            newMonster = kYellowBobaMonster;
                                          } else if (food['image'] ==
                                              kDumpling) {
                                            newMonster = kYellowDumplingMonster;
                                          } else if (food['image'] == kSalad) {
                                            newMonster = kYellowSaladMonster;
                                          } else {
                                            newMonster = kYellowMonster;
                                          }
                                          if (food['qty'].value > 0) {
                                            controller.centerMonster.value =
                                                newMonster;
                                            food['qty'].value--;
                                            await Future.delayed(
                                                const Duration(seconds: 2));
                                            controller.centerMonster.value =
                                                kYellowMonster;
                                          }
                                        }
                                      },
                                      child: Image.asset(
                                        food['image'],
                                        width: 43.w,
                                        height: 43.h,
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 5.h,
                                      right: 0.w,
                                      child: Obx(
                                        () => Text(
                                          'x${food['qty'].value}',
                                          style:
                                              AppStyles.characterNameTextStyle()
                                                  .copyWith(fontSize: 20.sp),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        )),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.scrollToNext();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.w),
                      child: Image.asset(
                        kNextIcon,
                        width: 20.w,
                        height: 20.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
