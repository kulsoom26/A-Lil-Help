import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/views/screens/auth/controller/auth_controller.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';

class OtpVerificationScreen extends GetView<AuthController> {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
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
                
            SizedBox(height: 63.h),
              Text(
                'OTP Verification',
                style: AppStyles.quoteHeadingTextStyle(),
              ),
              SizedBox(height: 12.h),
              Text(
                'Please enter the 4-digit code sent to\nyour email address,',
                     textAlign: TextAlign.center,
                style:  AppStyles.quoteTextStyle(),
              ),
              SizedBox(height: 35.h),
              PinCodeTextField(
                appContext: context,
                length: 4,
                onChanged: (value) {
                  controller.otp.value = value; 
                },
                keyboardType: TextInputType.number,
                textStyle: AppStyles.quoteHeadingTextStyle(),
                pinTheme: PinTheme(
                  activeColor: kSecondaryColor,
                  selectedColor: kGreyColor,
                  inactiveColor: kGreyColor,
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 50.h,
                  fieldWidth: 50.w,
                ),
              ),
               SizedBox(height:80.h),
             Obx(
               () => controller.isLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: kSecondaryColor,
                          ),
                        )
                      : CustomButton(
                  onTap: () {
                    controller.verifyOtp();
                  },
                  title: "Verify",
                  bgColor: kSecondaryColor,
                  width: 349.w,
                  height: 43.h,
                ),
             ),
              SizedBox(height:20.h),
            ],
          ),
        ),
      ),
    );
  }
}
