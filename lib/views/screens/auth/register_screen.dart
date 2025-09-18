import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/screens/auth/controller/auth_controller.dart';
import 'package:validators/validators.dart';

import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_textfield.dart';

class RegisterScreen extends GetView<AuthController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKeyRegister,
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
                  'Sign Up',
                  style: AppStyles.quoteHeadingTextStyle(),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Text(
                  'Fill in the details to create your account.',
                  style: AppStyles.quoteTextStyle(),
                ),
                SizedBox(
                  height: 38.h,
                ),
                Text(
                  'Name',
                  style: AppStyles.calendarTitleTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w800),
                ),
                SizedBox(
                  height: 12.h,
                ),
                CustomTextFormField(
                    hint: "Enter your name",
                    validator: (text) {
                      if (text == null) {
                        return "Please enter a valid name";
                      }
                      return null;
                    },
                    isPassword: false,
                    textEditingController: controller.nameController,
                    textInputType: TextInputType.name),
                SizedBox(
                  height: 20.h,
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
                    textEditingController: controller.emailControllerRegister,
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
                    textEditingController:
                        controller.passwordControllerRegister,
                    isPassword: true,
                    isPasswordVisible: controller.isPasswordRegister.value,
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
                      controller.isPasswordRegister.value =
                          !controller.isPasswordRegister.value;
                    },
                  ),
                ),
                SizedBox(
                  height: 13.h,
                ),
                Row(
                  children: [
                    Obx(
                      () => GestureDetector(
                        onTap: () {
                          controller.isAccept.value =
                              !controller.isAccept.value;
                        },
                        child: Container(
                          width: 15.w,
                          height: 15.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.r),
                              color: controller.isAccept.value
                                  ? kSecondaryColor
                                  : Colors.transparent,
                              border: Border.all(
                                  color: controller.isAccept.value
                                      ? kSecondaryColor
                                      : kBlackColor.withOpacity(0.25),
                                  width: 1.5)),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 7.w,
                    ),
                    Text(
                      'I accept ',
                      style: AppStyles.settingsTextStyle().copyWith(
                        fontSize: 13.sp,
                        color: kHintColor,
                      ),
                    ),
                    Text(
                      'Terms & Conditions ',
                      style: AppStyles.settingsTextStyle().copyWith(
                        fontSize: 13.sp,
                        color: kSecondaryColor,
                      ),
                    ),
                    Text(
                      'of this platform',
                      style: AppStyles.settingsTextStyle().copyWith(
                        fontSize: 13.sp,
                        color: kHintColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 77.h,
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
                            if (controller.formKeyRegister.currentState!
                                .validate()) {
                              controller.register();
                            }
                          },
                          title: "Sign Up",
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
                      'Already have an account? ',
                      style: AppStyles.quoteTextStyle(),
                    ),
                    GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Text(
                          'Sign In',
                          style: AppStyles.quoteTextStyle().copyWith(
                              color: kSecondaryColor,
                              fontWeight: FontWeight.bold),
                        ))
                  ],
                ),
                SizedBox(
                  height: 19.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
