
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../custom_widgets/custom_snackbar.dart';
import '../../../../services/auth_service.dart';

class AuthController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final formKeyRegister = GlobalKey<FormState>();
  final formKeyForgotPassword = GlobalKey<FormState>();
  final formKeyResetPassword = GlobalKey<FormState>();
  TextEditingController emailControllerLogin = TextEditingController();
  TextEditingController passwordControllerLogin = TextEditingController();
  TextEditingController emailControllerRegister = TextEditingController();
  TextEditingController emailControllerForgot = TextEditingController();
  TextEditingController passwordControllerRegister = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmNewPassword = TextEditingController();
  RxBool isPasswordShow1 = true.obs;
  RxBool isPasswordShow2 = true.obs;
  RxBool isLoading = false.obs;
  RxString otp = ''.obs;
  RxBool isPassword = true.obs;
  RxBool isPasswordRegister = true.obs;
  RxBool isPasswordRegister2 = true.obs;
  RxBool isRememberMe = false.obs;
  RxBool isAccept = false.obs;

  void login() {
    String email = emailControllerLogin.text.trim();
    String password = passwordControllerLogin.text.trim();
    isLoading.value = true;
    AuthService().signIn(email, password).then((_) {
      isLoading.value = false;
    }).catchError((error) {
      isLoading.value = false;
      showCustomSnackbar("Error", error.toString());
    });
  }

  void register() {
    String email = emailControllerRegister.text.trim();
    String password = passwordControllerRegister.text.trim();
    String name = nameController.text.trim();

    if (!isAccept.value) {
      showCustomSnackbar("Error", "Please accept our terms and conditions.");
    } else {
      isLoading.value = true;
      AuthService().signUp(name, email, password).then((_) {
        isLoading.value = false;
        emailControllerRegister.clear();
        passwordControllerRegister.clear();
        nameController.clear();
        isAccept.value = false;
      }).catchError((error) {
        isLoading.value = false;
        showCustomSnackbar("Error", error.toString());
      });
    }
  }

  void forgotPassword() {
    String email = emailControllerForgot.text.trim();
    isLoading.value = true;
    AuthService().sendOtpToEmail(email).then((_) {
      isLoading.value = false;
    }).catchError((error) {
      isLoading.value = false;
      showCustomSnackbar("Error", error.toString());
    });
  }

   void verifyOtp() {
    String email = emailControllerForgot.text.trim();
    if (otp.value.length != 4) {
      showCustomSnackbar("Error", "Please enter a valid 4-digit OTP");
    } else {
      isLoading.value = true;
      AuthService().verifyOtp(email, otp.value).then((_) {
        isLoading.value=false;
      }).catchError((error) {
        isLoading.value=false;
        showCustomSnackbar("Error", error.toString());
      });
    }
  }

  void resetPassword() {
    String pass1 = newPassword.text.trim();
    String pass2 = confirmNewPassword.text.trim();
    String email = emailControllerForgot.text.trim();

    if (pass1 != pass2) {
      showCustomSnackbar("Error", "Passwords do not match");
    } else {
      isLoading.value = true;
      AuthService().resetPassword(email, pass1,).then((_) {
        isLoading.value = false;
      }).catchError((error) {
        isLoading.value = false;
        showCustomSnackbar("Error", error.toString());
      });
    }
  }
}
