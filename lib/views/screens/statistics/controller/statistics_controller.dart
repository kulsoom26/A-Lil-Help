import 'dart:developer';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_images.dart';

import '../../../../services/day_services.dart';

class StatisticsController extends GetxController {
  var tabText = 'Monthly'.obs;
  RxList<Map<String, dynamic>> monthlyAnalytics = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> annualAnalytics = <Map<String, dynamic>>[].obs;
  var percentages = <dynamic>[].obs;
  RxList<ui.Image> emojiImages = <ui.Image>[].obs;

  Future<void> fetchMonthlyAnalytics() async {
  final DayService dayService = DayService();
  DateTime _focusedDay = DateTime.now();
  final response = await dayService.getMonthlyAnalytics(year: _focusedDay.year, month: _focusedDay.month);

  if (response != null) {
    monthlyAnalytics.clear();
    List<Map<String, dynamic>> daysData =
        List<Map<String, dynamic>>.from(response['days']);
    monthlyAnalytics.addAll(daysData);

    final barChart = response['barChart'];
    if (barChart is Map<String, dynamic>) {
      percentages.clear();  
      barChart.forEach((key, value) {
          percentages.add(value);  
      });
      log('Percentages: $percentages');
    }

    log('Bar Chart: $barChart');
  } else {
    // showCustomSnackbar('Error', 'Failed to load monthly analytics data');

  }
}

  Future<void> fetchAnnuallyAnalytics() async {
  final DayService dayService = DayService();
  final response = await dayService.getAnnualAnalytics();

  if (response != null) {
    annualAnalytics.clear();
    List<Map<String, dynamic>> daysData = response;
    annualAnalytics.addAll(daysData);
    log(annualAnalytics.toString(), name: 'Annual Data Loaded');
  } else {
    log('Failed to load data');
  }
}


  Future<void> processEmojiImages() async {
    List<ui.Image> images = [];
    List<String> emojiPaths = [
      kDepressedEmoji,
      kSadEmoji,
      kOkayEmoji,
      kHappyEmoji,
      kGreatEmoji
    ];

    for (var entry in monthlyAnalytics) {
      int dayStatus = entry['dayStatus'];
      if (dayStatus >= 0 && dayStatus < emojiPaths.length) {
        final ByteData data = await rootBundle.load(emojiPaths[dayStatus]);
        final ui.Codec codec =
            await ui.instantiateImageCodec(data.buffer.asUint8List());
        final ui.FrameInfo frameInfo = await codec.getNextFrame();
        images.add(frameInfo.image);
      }
    }

    emojiImages.value = images;
  }

  List<String> emojiPaths1 = [
    kGreatEmoji,
    kHappyEmoji,
    kOkayEmoji,
    kSadEmoji,
    kDepressedEmoji,
  ];

  @override
  void onInit() {
    super.onInit();
    processEmojiImages();
    
  }
}
