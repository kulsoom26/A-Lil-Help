import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/custom_widgets/custom_textfield.dart';
import 'package:mental_h_app/views/screens/auth/controller/auth_controller.dart';
import 'package:validators/validators.dart';

import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';

class ForgotPasswordScreen extends GetView<AuthController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKeyForgotPassword,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 57.h,
                ),
                Center(
                    child: Image.asset(
                  kSplashScreenImage,
                  width: 158.w,
                  height: 142.h,
                )),
                SizedBox(
                  height: 108.h,
                ),
                Center(
                  child: Text(
                    'Forgot Your Password?',
                    style: AppStyles.quoteHeadingTextStyle(),
                  ),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Center(
                  child: Text(
                    'Please enter your email address to reset\nyour password.',
                    textAlign: TextAlign.center,
                    style: AppStyles.quoteTextStyle(),
                  ),
                ),
                SizedBox(
                  height: 27.h,
                ),
                Text(
                  'Email',
                  style: AppStyles.calendarTitleTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w800),
                ),
                SizedBox(
                  height: 12.h,
                ),
                CustomTextFormField(
                    hint: "Enter your email",
                    validator: (text) {
                      if (text == null) {
                        return "Please enter a valid email address";
                      } else {
                        if (isEmail(text)) {
                          return null;
                        }
                        return "Please enter a valid email address";
                      }
                    },
                    isPassword: false,
                    textEditingController: controller.emailControllerForgot,
                    textInputType: TextInputType.emailAddress),
                SizedBox(
                  height: 105.h,
                ),
                Obx(
                  () => controller.isLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: kSecondaryColor,
                          ),
                        )
                      : CustomButton(
                    onTap: () {
                      if (controller.formKeyForgotPassword.currentState!
                          .validate()) {
                       controller.forgotPassword();
                      }
                    },
                    title: "Reset",
                    bgColor: kSecondaryColor,
                    width: 349.w,
                    height: 43.h,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
