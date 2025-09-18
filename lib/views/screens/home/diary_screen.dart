
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/custom_widgets/custom_button.dart';
import 'package:mental_h_app/views/custom_widgets/custom_snackbar.dart';
import 'package:mental_h_app/views/screens/home/controller/home_controller.dart';

import '../../../utils/app_styles.dart';

class DiaryScreen extends GetView<HomeController> {
  const DiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final id = Get.arguments['id'];
    String mood = Get.arguments['dayMood'];
    final date = Get.arguments['date'];
    controller.moodselected.value = mood;
    // print(date);
    final List<String> emotion =
        List<String>.from(Get.arguments['emotions'] ?? []);
    final List<String> social =
        List<String>.from(Get.arguments['social'] ?? []);
    final String sleep = Get.arguments['sleep'] ?? '';

    controller.selectedEmotion.value = emotion;
    controller.selectedSocial.value = social;

    final TextEditingController noteController =
        TextEditingController(text: Get.arguments['notes']);
    controller.selectedSleep.value = sleep;
    final ScrollController scrollController = ScrollController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kWhiteColor,
        surfaceTintColor: kWhiteColor,
        title: Text(
          date,
          style: AppStyles.appbarTextStyle().copyWith(fontSize: 32.sp),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: kWhiteColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 43.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomButton(
                      onTap: () {
                        Get.back();
                      },
                      title: "Skip",
                      bgColor: kSecondaryColor,
                      width: 103.w,
                      height: 43.h),
                  CustomButton(
                      onTap: () async {
                        try {
                          DateTime parsedDate =
                              DateFormat('EEEE, MMM d').parse(date);
                          parsedDate = DateTime(DateTime.now().year,
                              parsedDate.month, parsedDate.day);

                          String formattedDate =
                              DateFormat('yyyy-MM-ddTHH:mm:ss.SSS')
                                  .format(parsedDate.toLocal());

                          print('Original date: $date');
                          print('Formatted date: $formattedDate');

                          await controller.updateDay(
                            id: id,
                            date: formattedDate,
                            notes: noteController.text,
                            mood: controller.moodselected.value,
                          );
                        } catch (e) {
                          print('Error: $e');
                          showCustomSnackbar('Error',
                              'An error occurred while updating the day.');
                        }
                      },
                      title: "Done",
                      bgColor: kSecondaryColor,
                      width: 103.w,
                      height: 43.h),
                ],
              ),
              SizedBox(height: 36.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Mood', style: AppStyles.titleTextStyle()),
                  Obx(
                    () => DropdownButton<String>(
                      value: controller.moodselected.value,
                      onChanged: (String? newValue) {
                        controller.moodselected.value = newValue!;
                      },
                      items: <String>['Great', 'Good', 'Meh', 'Sad', 'Very Sad']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 11.h,
              ),
              Text('Emotions', style: AppStyles.titleTextStyle()),
              SizedBox(height: 10.h),
              Container(
                width: 349.w,
                height: 150.h,
                decoration: AppStyles.emotionsBoxDecoration(),
                child: Obx(
                  () => RawScrollbar(
                    padding:
                        EdgeInsets.only(top: 12.h, bottom: 12.h, right: 7.w),
                    controller: scrollController,
                    thumbColor: kBlackColor,
                    trackColor: kPrimaryColor,
                    trackVisibility: true,
                    radius: const Radius.circular(20.0),
                    thickness: 6.w,
                    thumbVisibility: true,
                    child: ScrollConfiguration(
                      behavior: const ScrollBehavior().copyWith(
                        scrollbars: false,
                        overscroll: false,
                      ),
                      child: GridView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.only(right: 20.w),
                        scrollDirection: Axis.vertical,
                        itemCount: controller.emotionsList.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          childAspectRatio: 1 / 0.8,
                        ),
                        itemBuilder: (context, gridIndex) {
                          final emotionItem =
                              controller.emotionsList[gridIndex];
                          return Obx(() {
                            final isSelected = controller.selectedEmotion
                                .contains(emotionItem['image']);

                            return InkWell(
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              splashColor: Colors.transparent,
                              onTap: () {
                                controller.updateSelectedEmotion(
                                    emotionItem['image']);
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    emotionItem['image'],
                                    width: isSelected ? 45.w : 40.w,
                                    height: isSelected ? 45.h : 40.h,
                                  ),
                                  Text(
                                    emotionItem['text'],
                                    style:
                                        AppStyles.captionTextStyle().copyWith(
                                      color: isSelected
                                          ? kSecondaryColor
                                          : kBlackColor,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 11.h,
              ),
              Text('Sleep', style: AppStyles.titleTextStyle()),
              SizedBox(height: 10.h),
              Container(
                width: 349.w,
                height: 90.h,
                decoration: AppStyles.emotionsBoxDecoration(),
                child: Obx(
                  () => GridView.builder(
                    itemCount: controller.sleepList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, gridIndex) {
                      final sleepItem = controller.sleepList[gridIndex];
                      return Obx(() {
                        final isSelected = sleepItem['image'] ==
                            controller.selectedSleep.value;

                        return InkWell(
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          onTap: () {
                            controller.updateSelectedSleep(sleepItem['image']);
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                sleepItem['image'],
                                width: isSelected ? 45.w : 40.w,
                                height: isSelected ? 45.h : 40.h,
                              ),
                              Text(
                                sleepItem['text'],
                                textAlign: TextAlign.center,
                                style: AppStyles.captionTextStyle().copyWith(
                                  color: isSelected
                                      ? kSecondaryColor
                                      : kBlackColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      });
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 11.h,
              ),
              Text('Social', style: AppStyles.titleTextStyle()),
              SizedBox(height: 10.h),
              Container(
                width: 349.w,
                height: 163.h,
                decoration: AppStyles.emotionsBoxDecoration(),
                child: Obx(
                  () => GridView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: controller.socialsList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 1 / 0.9,
                    ),
                    itemBuilder: (context, gridIndex) {
                      final socialItem = controller.socialsList[gridIndex];
                      return Obx(() {
                        final isSelected = controller.selectedSocial
                            .contains(socialItem['image']);
                        return InkWell(
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          onTap: () {
                            controller
                                .updateSelectedSocial(socialItem['image']);
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                socialItem['image'],
                                width: isSelected ? 44.w : 40.w,
                                height: isSelected ? 44.h : 40.h,
                              ),
                              Text(
                                socialItem['text'],
                                textAlign: TextAlign.center,
                                style: AppStyles.captionTextStyle().copyWith(
                                  color: isSelected
                                      ? kSecondaryColor
                                      : kBlackColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      });
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 17.h,
              ),
              Text('Inside Scoop', style: AppStyles.titleTextStyle()),
              SizedBox(height: 10.h),
              Container(
                width: 349.w,
                decoration: BoxDecoration(
                  color: kWhiteColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: kBlackColor, width: 2.w),
                ),
                child: TextFormField(
                  controller: noteController,
                  maxLines: 5,
                  style: AppStyles.normalTextStyle(),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(10.w),
                    border: InputBorder.none,
                    hintText: "Write here...",
                    hintStyle: AppStyles.hintTextStyle(),
                  ),
                ),
              ),
              SizedBox(
                height: 45.h,
              ),
              CustomButton(
                onTap: () async {
                  // if (controller.selectedEmotion.isEmpty ||
                  //     controller.selectedSleep.isEmpty ||
                  //     controller.selectedSocial.isEmpty) {
                  //   showCustomSnackbar('Invalid Input',
                  //       "Kindly select your emotion, sleep, and social");
                  //   return;
                  // }

                  try {
                    DateTime parsedDate = DateFormat('EEEE, MMM d').parse(date);
                    parsedDate = DateTime(
                        DateTime.now().year, parsedDate.month, parsedDate.day);
                    String formattedDate = DateFormat('yyyy-MM-ddTHH:mm:ss.SSS')
                        .format(parsedDate);

                    print('Original date: $date');
                    print('Formatted date: $formattedDate');

                    await controller.updateDay(
                      id: id,
                      date: formattedDate,
                      notes: noteController.text,
                      mood: controller.moodselected.value,
                    );
                  } catch (e) {
                    print('Error: $e');
                    showCustomSnackbar(
                        'Error', 'An error occurred while updating the day.');
                  }
                },
                title: "Done",
                bgColor: kSecondaryColor,
                width: 349.w,
                height: 43.h,
              ),
              SizedBox(
                height: 49.h,
              )
            ],
          ),
        ),
      ),
    );
  }
}
