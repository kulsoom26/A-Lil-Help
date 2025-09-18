import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:mental_h_app/views/screens/bottom_navbar/controller/bottom_navbar_controller.dart';
import 'package:intl/intl.dart';
import 'package:mental_h_app/views/screens/home/controller/home_controller.dart';
import '../../custom_widgets/custom_drawer.dart';
import '../../custom_widgets/custom_header.dart';

class BottomNavbarScreen extends GetView<BottomNavbarController> {
  const BottomNavbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeController home = Get.put(HomeController());
    return Obx(() => Scaffold(
          appBar: controller.selectedIndex.value == 0
              ? CustomAppBar(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        onTap: () => controller.pickDate(context),
                        child: const CircleAvatar(
                          backgroundColor: kSecondaryColor,
                          radius: 12.5,
                          child: Center(
                            child: Icon(Icons.keyboard_arrow_left),
                          ),
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Obx(() => Text(
                            DateFormat('dd MMM yyyy')
                                .format(controller.selectedDate.value),
                            style: AppStyles.appBarDateTextStyle(),
                          )),
                      SizedBox(width: 12.w),
                      InkWell(
                        onTap: () => controller.pickDate(context),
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
                  showBackButton: false,
                )
              : controller.selectedIndex.value == 1
                  ? CustomAppBar(
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Play Time',
                            style: AppStyles.appbarTextStyle(),
                          ),
                        ],
                      ),
                      showBackButton: false,
                    )
                  : controller.selectedIndex.value == 2
                      ? CustomAppBar(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Statistics',
                                style: AppStyles.appbarTextStyle(),
                              ),
                            ],
                          ),
                          showBackButton: false,
                        )
                      : CustomAppBar(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Settings',
                                style: AppStyles.appbarTextStyle(),
                              ),
                            ],
                          ),
                          showBackButton: false,
                        ),
          drawer: const CustomDrawer(),
          body: controller.getCurrentPage(),
          bottomNavigationBar: BottomAppBar(
            height: 78.h,
            color: kSecondaryColor2,
            elevation: 0,
            shape: const CircularNotchedRectangle(),
            notchMargin: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _bottomNavigationBarItem(kHomeIcon, kHomeIcon, 0, controller),
                _bottomNavigationBarItem(
                    kPlayIcon, kPlayActiveIcon, 1, controller),
                SizedBox(width: 30.w),
                _bottomNavigationBarItem(
                    kStatisticsIcon, kStatsActiveIcon, 2, controller),
                _bottomNavigationBarItem(
                    kSettingsInavtiveIcon, kSettingsIcon, 3, controller),
              ],
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: () => _showEmojiDialog(context, controller, home),
            elevation: 5,
            shape: const CircleBorder(),
            child: Obx(
              () => Image.asset(
                controller.selectedEmoji.value,
                height: 52.h,
                width: 60.w,
              ),
            ),
          ),
        ));
  }

  Widget _bottomNavigationBarItem(String iconPath, String iconPathActive,
      int index, BottomNavbarController controller) {
    bool isSelected = controller.selectedIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeTabIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isSelected
              ? Image.asset(
                  iconPathActive,
                  height: 41.7.h,
                  width: 40.w,
                  color: isSelected ? kBlackColor : null,
                )
              : Image.asset(
                  iconPath,
                  height: 41.7.h,
                  width: 40.w,
                  color: isSelected ? kBlackColor : null,
                ),
        ],
      ),
    );
  }
}

void _showEmojiDialog(BuildContext context, BottomNavbarController controller,
    HomeController home) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 100.h,
            child: Material(
              color: Colors.transparent,
              child: Column(
                children: [
                  Container(
                    width: 328.w,
                    decoration: BoxDecoration(
                      color: kWhiteColor,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          spreadRadius: 5,
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 10.w, right: 10.w, top: 11.h, bottom: 18.h),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'How was your day?',
                            style: AppStyles.blackTextStyle(),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildEmojiOption(
                                  controller, kGreatEmoji, 'Great', home),
                              _buildEmojiOption(
                                  controller, kHappyEmoji, 'Good', home),
                              _buildEmojiOption(
                                  controller, kOkayEmoji, 'Meh', home),
                              _buildEmojiOption(
                                  controller, kSadEmoji, 'Sad', home),
                              _buildEmojiOption(controller, kDepressedEmoji,
                                  'Very Sad', home),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  ClipPath(
                    clipper: DownwardTriangleClipper(),
                    child: Container(
                      height: 20.h,
                      width: 30.w,
                      color: kWhiteColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );
}

class DownwardTriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

Widget _buildEmojiOption(BottomNavbarController controller, String imagePath,
    String mood, HomeController home) {
  return GestureDetector(
    onTap: () {
      controller.updateMood(imagePath);
      Get.back();
      home.updateOrAddMood(imagePath, mood);
    },
    child: Image.asset(
      imagePath,
      height: 43.h,
      width: 44.w,
    ),
  );
}
