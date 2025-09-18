import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  var isSwitched = true.obs;
  var isSwitched2 = false.obs;
  var isSwitched3 = false.obs;
  var selectedDay = 'Mon'.obs;
  var selectedMood = 'Edit'.obs;
  TextEditingController review = TextEditingController(text: '');
}
