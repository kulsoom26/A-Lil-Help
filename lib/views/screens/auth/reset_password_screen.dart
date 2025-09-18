import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/custom_widgets/custom_textfield.dart';
import 'package:mental_h_app/views/screens/auth/controller/auth_controller.dart';

import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';

class ResetPasswordScreen extends GetView<AuthController> {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKeyResetPassword,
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
                    height: 68.h,
                  ),
                  Center(
                    child: Text(
                      'Reset Password',
                      style: AppStyles.quoteHeadingTextStyle(),
                    ),
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  Center(
                    child: Text(
                      'Please enter your new password.',
                      textAlign: TextAlign.center,
                      style: AppStyles.quoteTextStyle(),
                    ),
                  ),
                  SizedBox(
                    height: 27.h,
                  ),
                  Text(
                  'New Password',
                  style: AppStyles.calendarTitleTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w800),
                ),
                SizedBox(
                  height: 12.h,
                ),
                Obx(
                  () => CustomTextFormField(
                    hint: "Enter your new password",
                    textEditingController: controller.newPassword,
                    isPassword: true,
                    isPasswordVisible: controller.isPasswordShow1.value,
                    textInputType: TextInputType.visiblePassword,
                    validator: (text) {
                      if (text == null || text.isEmpty) {
                        return "Enter valid password";
                      } else if (text.length < 8) {
                        return "Password should be atleast 8 characters";
                      }
                      return null;
                    },
                    onPressSuffix: () {
                      controller.isPasswordShow1.value = !controller.isPasswordShow1.value;
                    },
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Text(
                  'Confirm New Password',
                  style: AppStyles.calendarTitleTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w800),
                ),
                SizedBox(
                  height: 12.h,
                ),
                Obx(
                  () => CustomTextFormField(
                    hint: "Confirm your new password",
                    textEditingController: controller.confirmNewPassword,
                    isPassword: true,
                    isPasswordVisible: controller.isPasswordShow2.value,
                    textInputType: TextInputType.visiblePassword,
                    validator: (text) {
                      if (text == null || text.isEmpty) {
                        return "Enter valid password";
                      } else if (text.length < 8) {
                        return "Password should be atleast 8 characters";
                      }
                      return null;
                    },
                    onPressSuffix: () {
                      controller.isPasswordShow2.value = !controller.isPasswordShow2.value;
                    },
                  ),
                ),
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
                        if (controller.formKeyResetPassword.currentState!
                            .validate()) {
                          controller.resetPassword();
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
