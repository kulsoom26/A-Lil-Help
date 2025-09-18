import 'package:get/get.dart';
import 'package:mental_h_app/views/screens/auth/controller/auth_controller.dart';
import 'package:mental_h_app/views/screens/bottom_navbar/controller/bottom_navbar_controller.dart';
import 'package:mental_h_app/views/screens/drawer_screens/controller/drawer_screen_controller.dart';
import 'package:mental_h_app/views/screens/home/controller/home_controller.dart';
import 'package:mental_h_app/views/screens/play/controller/play_controller.dart';
import 'package:mental_h_app/views/screens/settings/controller/settings_controller.dart';
import 'package:mental_h_app/views/screens/statistics/controller/statistics_controller.dart';

class ScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavbarController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => PlayController());
    Get.lazyPut(() => StatisticsController());
    Get.lazyPut(() => SettingsController());
    Get.lazyPut(() => DrawerScreensController());
    Get.lazyPut(() => AuthController());
  }
}
