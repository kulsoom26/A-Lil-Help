import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_strings.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:mental_h_app/views/screens/auth/controller/auth_controller.dart';
import 'package:validators/validators.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_textfield.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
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
                  height: 59.h,
                ),
                Text(
                  'Sign In',
                  style: AppStyles.quoteHeadingTextStyle(),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Text(
                  'Welcome back to app',
                  style: AppStyles.quoteTextStyle(),
                ),
                SizedBox(
                  height: 38.h,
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
                    textEditingController: controller.emailControllerLogin,
                    textInputType: TextInputType.emailAddress),

               
                SizedBox(
                  height: 20.h,
                ),
                Text(
                  'Password',
                  style: AppStyles.calendarTitleTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w800),
                ),
                SizedBox(
                  height: 12.h,
                ),
                Obx(
                  () => CustomTextFormField(
                    hint: "Enter your password",
                    textEditingController: controller.passwordControllerLogin,
                    isPassword: true,
                    isPasswordVisible: controller.isPassword.value,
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
                      controller.isPassword.value =
                          !controller.isPassword.value;
                    },
                  ),
                ),
                SizedBox(
                  height: 13.h,
                ),
                Row(
                  children: [
                    // Obx(
                    //   () => GestureDetector(
                    //     onTap: () {
                    //       controller.isRememberMe.value =
                    //           !controller.isRememberMe.value;
                    //     },
                    //     child: Container(
                    //       width: 15.w,
                    //       height: 15.h,
                    //       decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(15.r),
                    //           color: controller.isRememberMe.value
                    //               ? kSecondaryColor
                    //               : Colors.transparent,
                    //           border: Border.all(
                    //               color: controller.isRememberMe.value
                    //                   ? kSecondaryColor
                    //                   : kBlackColor.withOpacity(0.25),
                    //               width: 1.5)),
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(
                    //   width: 7.w,
                    // ),
                    // Text(
                    //   'Remember Me',
                    //   style: AppStyles.settingsTextStyle().copyWith(
                    //     fontSize: 13.sp,
                    //     color: kHintColor,
                    //   ),
                    // ),
                    const Spacer(),
                    GestureDetector(
                        onTap: () {
                          Get.toNamed(kForgotPasswordScreenRoute);
                        },
                        child: Text(
                          'Forgot Password?',
                          style: AppStyles.settingsTextStyle().copyWith(
                            fontSize: 13.sp,
                            color: kHintColor,
                          ),
                        )),
                  ],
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
                      if (controller.formKey.currentState!.validate()) {
                        controller.login();
                      }
                    },
                    title: "Sign In",
                    bgColor: kSecondaryColor,
                    width: 349.w,
                    height: 43.h,
                  ),
                ),
                SizedBox(
                  height: 19.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account? ',
                      style: AppStyles.quoteTextStyle(),
                    ),
                    GestureDetector(
                        onTap: () {
                          Get.toNamed(kRegisterScreenRoute);
                        },
                        child: Text(
                          'Sign Up',
                          style: AppStyles.quoteTextStyle().copyWith(
                              color: kSecondaryColor,
                              fontWeight: FontWeight.bold),
                        ))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
