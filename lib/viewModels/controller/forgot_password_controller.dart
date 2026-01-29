import 'dart:convert';

import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/login_view.dart';
import 'package:ez_medrex/view/otp_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final _loginRepo = AuthRepository();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  UserPreferences userPreferences = UserPreferences();

  RxBool loading = false.obs;
  RxBool changePassLoading = false.obs;
  RxBool obscurePassword = true.obs;
  RxBool obscureConfirmPassword = true.obs;

  void obscurePasswordToggle() {
    obscurePassword.value = !obscurePassword.value;
  }

  void obscureConfirmPasswordToggle() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void forgotPassword() {
    try {
      loading.value = true;
      Map data = {
        'email': emailController.text,
      };

      _loginRepo.forgotPassword(json.encode(data)).then((value) {
        if (value["success"] == true) {
          loading.value = false;
          userPreferences.saveUserId(value["data"]["userId"]);
          Utils.snackBar('Forgot Password', value["message"].toString());

          Get.to(() => OtpView(
                fromForgetPassword: true,
                userEmail: emailController.text,
              ));
        } else {
          loading.value = false;

          Utils.snackBar('Forgot Password', value["message"].toString());
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    } catch (error) {
      loading.value = false;
      debugPrint(error.toString());
    }
  }

  void changePassword() {
    try {
      changePassLoading.value = true;
      Map data = {
        'password': passwordController.text,
      };

      _loginRepo.resetPassword(data, localToken.value.toString()).then((value) {
        if (value["success"] == true) {
          changePassLoading.value = false;

          Utils.snackBar('Password', value["message"].toString());
          Get.delete<ForgotPasswordController>();

          Get.offUntil(
            GetPageRoute(
              page: () {
                return const LoginView();
              },
            ),
            (route) => route.settings.name == "/loginview",
          );
        } else {
          changePassLoading.value = false;

          Utils.snackBar('Password', value["message"].toString());
        }
      }).onError((error, stackTrace) {
        changePassLoading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    } catch (error) {
      changePassLoading.value = false;
      debugPrint(error.toString());
    }
  }
}
