import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mental_h_app/utils/app_images.dart';

import '../../../../services/goal_services.dart';
import '../../../custom_widgets/custom_snackbar.dart';
import '../../home/controller/home_controller.dart';

class DrawerScreensController extends GetxController {
  RxList<Map<String, dynamic>> goalsList = <Map<String, dynamic>>[].obs;
  TextEditingController addGoalController = TextEditingController();
  var isActive = false.obs;
  HomeController cont = Get.put(HomeController());

  Future<void> initializeGoals() async {
    final GoalsService goalsService = GoalsService();
    goalsList.value = await goalsService.fetchGoals();
    checkGoalsStatus();
  }

  void checkGoalsStatus() {
    int completedGoalsCount =
        goalsList.where((goal) => !goal['isCompleted'].value).length;
    isActive.value = completedGoalsCount < 3;
  }

  Future<void> addGoal() async {
    final goalTitle = addGoalController.text.trim();
    if (goalTitle.isEmpty) {
      showCustomSnackbar("Error", "Goal title cannot be empty.");
      return;
    }
    final GoalsService goalsService = GoalsService();

    final newGoal = await goalsService.addGoal(goalTitle);
    if (newGoal != null) {
      goalsList.add(newGoal);
      checkGoalsStatus();
      addGoalController.clear();
      cont.initializeGoals();

      Get.close(1);
    }
  }

  void deleteGoal(String goalId) async {
    final success = await GoalsService().deleteGoal(goalId);
    if (success) {
      goalsList.removeWhere((goal) => goal['id'] == goalId);
      goalsList.refresh();
      checkGoalsStatus();
      cont.initializeGoals();
      Get.close(1);
    }
  }

  void updateGoal(String goalId, bool status) async {
    final success = await GoalsService().updateGoalStatus(goalId, status);
    if (success) {
      final goalIndex = goalsList.indexWhere((goal) => goal['id'] == goalId);
      if (goalIndex != -1) {
        goalsList[goalIndex]['isCompleted'](status);
        goalsList.refresh();
      }
      checkGoalsStatus();
      cont.initializeGoals();
    }
  }

  Rx<DateTime> selectedDate = DateTime.now().obs;
  void incrementMonth() {
    selectedDate.value = DateTime(
      selectedDate.value.year,
      selectedDate.value.month + 1,
      selectedDate.value.day,
    );
    updateFilteredList();
  }

  HomeController homeController = Get.find<HomeController>();

  void decrementMonth() {
    selectedDate.value = DateTime(
      selectedDate.value.year,
      selectedDate.value.month - 1,
      selectedDate.value.day,
    );
    updateFilteredList();
  }

  RxList<Map<String, dynamic>> filteredDetailsList =
      <Map<String, dynamic>>[].obs;

  void updateFilteredList() {
    final selectedMonth = DateFormat('MMM').format(selectedDate.value);
    filteredDetailsList.value = homeController.detailsList
        .where((item) => item['date'].contains(selectedMonth))
        .toList();
  }

  RxList<String> imageList = <String>[
    kStart,
    kStartConvo,
    kGrowthMind,
    kGrowthMind2,
    kCopy1,
    kCopyBlank1,
    kCopy2,
    kCopyBlank2,
    kCopy3,
    kCopy4,
    kCopy5,
    kCopy6,
    kCopy7,
    kCopy8,
    kCopy9
  ].obs;

  @override
  void onInit() {
    super.onInit();
    initializeGoals();
    // if (goalsList.isEmpty) {
    //   isActive.value = true;
    // } else {
    //   checkGoalsStatus();
    // }
    updateFilteredList();
  }
}
