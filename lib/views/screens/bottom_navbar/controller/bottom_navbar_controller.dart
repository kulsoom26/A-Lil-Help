import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/app_images.dart';
import '../../../custom_widgets/custom_calendar_picker.dart';
import '../../home/home_screen.dart';
import '../../play/play_screen.dart';
import '../../settings/settings_screen.dart';
import '../../statistics/statistics_screen.dart';

class BottomNavbarController extends GetxController {
  RxString selectedEmoji = kHappyEmoji.obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;

  Future<void> pickDate(BuildContext context) async {
    await showDialog<DateTime>(
      context: context,
      builder: (context) => CustomDatePicker(
        selectedDate: selectedDate.value,
        onDateSelected: (newDate) {
          selectedDate.value = newDate;
          Get.back();
        },
      ),
    );
  }

  void changeTab(int index) {}

  void updateMood(String emoji) {
    selectedEmoji.value = emoji;
  }

  var selectedIndex = 0.obs;
  final pages = [
    const HomeScreen(),
    const PlayScreen(),
    const StatisticsScreen(),
    const SettingsScreen()
  ];

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  Widget getCurrentPage() {
    return pages[selectedIndex.value];
  }
}

