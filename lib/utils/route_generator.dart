import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_strings.dart';
import 'package:mental_h_app/views/screens/auth/forgot_password_screen.dart';
import 'package:mental_h_app/views/screens/auth/login_screen.dart';
import 'package:mental_h_app/views/screens/auth/otp_verification_screen.dart';
import 'package:mental_h_app/views/screens/auth/register_screen.dart';
import 'package:mental_h_app/views/screens/auth/reset_password_screen.dart';
import 'package:mental_h_app/views/screens/bottom_navbar/bottom_navbar_screen.dart';
import 'package:mental_h_app/views/screens/drawer_screens/freebie_details_screen.dart';
import 'package:mental_h_app/views/screens/drawer_screens/goals_screen.dart';
import 'package:mental_h_app/views/screens/drawer_screens/freebie_vault_screen.dart';
import 'package:mental_h_app/views/screens/drawer_screens/management_screen.dart';
import 'package:mental_h_app/views/screens/home/diary_screen.dart';
import 'package:mental_h_app/views/screens/home/home_screen.dart';
import 'package:mental_h_app/views/screens/home/view_all_content.dart';
import 'package:mental_h_app/views/screens/play/play_screen.dart';
import 'package:mental_h_app/views/screens/settings/settings_screen.dart';
import 'package:mental_h_app/views/screens/splash_screen.dart';
import 'package:mental_h_app/views/screens/statistics/statistics_screen.dart';

import 'screen_bindings.dart';

class RouteGenerator {
  static List<GetPage> getPages() {
    return [
      GetPage(
          name: kSplashScreenRoute,
          page: () => const SplashScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kBottomNavBarScreenRoute,
          page: () => const BottomNavbarScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kHomeScreenRoute,
          page: () => const HomeScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPlayScreenRoute,
          page: () => const PlayScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kStatisticsScreenRoute,
          page: () => const StatisticsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kSettingsScreenRoute,
          page: () => const SettingsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kGoalsScreenRoute,
          page: () => const GoalsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kManagementScreenRoute,
          page: () => const ManagementScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kInformationScreenRoute,
          page: () => const InformationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kDiaryScreenRoute,
          page: () => const DiaryScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kDetailedViewScreenRoute,
          page: () => const FreebieDetailsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kViewAllScreenRoute,
          page: () => const AllDiaryContent(),
          binding: ScreenBindings()),
      GetPage(
          name: kLoginScreenRoute,
          page: () => const LoginScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kRegisterScreenRoute,
          page: () => const RegisterScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kForgotPasswordScreenRoute,
          page: () => const ForgotPasswordScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kOtpScreenRoute,
          page: () => const OtpVerificationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kResetPasswordScreenRoute,
          page: () => const ResetPasswordScreen(),
          binding: ScreenBindings()),
    ];
  }
}
