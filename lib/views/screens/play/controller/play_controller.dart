import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/utils/app_images.dart';

class PlayController extends GetxController{
  var initialMonster = kPurpleMonster.obs;
  var centerMonster = kNoMonster.obs;
  RxDouble foodMoveUp = 0.0.obs;
  RxBool isAnimating = false.obs;
  RxList <Map<String,dynamic>> monsterList = <Map<String,dynamic>>[
    {
      'image': kFrust,
    },
    {
      'image': kEnvy,
    },
    {
      'image': kBoredeom,

    },
    {
      'image': kLonely,
    },
    {
      'image': kLost,
    },
    {
      'image': kNostalgia,
    },
    {
      'image': kYellowMonster,
    },
    {
      'image': kLove,
    },
    {
      'image': kPressured,
    },
    {
      'image': kFear,
    },
    {
      'image': kTired,
    },
    {
      'image': kProud,
    },
    {
      'image': kNervous,
    },
    {
      'image': kWorried,
    },
    {
      'image': kDepression,
    },
    {
      'image': kEmbarassed,
    },
    {
      'image': kPurpleMonster,
    },
    {
      'image': kCurious,
    },
  ].obs;
  RxList <Map<String,dynamic>> foodList = <Map<String,dynamic>>[
    {
      'image': kCookie,
      'qty':3.obs
    },
    {
      'image': kBrocolli,
      'qty':1.obs
    },
    {
      'image': kCarrot,
      'qty':6.obs

    },
    {
      'image': kApple,
      'qty':5.obs
    },
    {
      'image': kPizza,
      'qty':7.obs
    },
    {
      'image': kWater,
      'qty':2.obs
    },
    {
      'image': kBoba,
      'qty':12.obs
    },
    {
      'image': kSalad,
      'qty':21.obs
    },
    {
      'image': kDumpling,
      'qty':10.obs
    },
   
  ].obs;
  final ScrollController foodScrollController = ScrollController();

  void scrollToNext() {
    if (foodScrollController.hasClients) {
      foodScrollController.animateTo(
        foodScrollController.offset + 100.w,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}