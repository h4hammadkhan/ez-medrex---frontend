import 'dart:convert';

import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/reset_password_view.dart';
import 'package:ez_medrex/view/create_profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final authRepo = AuthRepository();
  final userPreferences = UserPreferences();
  final countDownController = CountDownController();
  final pinController = TextEditingController().obs;

  RxBool isCountOver = true.obs;
  RxBool loading = false.obs;
  RxBool reSendLoading = false.obs;
  RxBool otpEnabled = true.obs;

  void navigateToCreateProfile() {
    Get.to(() => const CreateProfileView());
  }

  void verifyOPT(String from) async {
    loading.value = true;
    String userId = await userPreferences.getUserId();
    Map data = {
      'userId': userId,
      'otp': pinController.value.text,
    };

    authRepo.verifyOptCode(json.encode(data)).then((value) {
      if (value["success"] == true) {
        localToken.value = value["data"]["token"];
        Get.delete<OtpController>();
        if (from == "signup") {
          Get.to(() => const CreateProfileView());
        } else {
          Get.to(() => const ResetPasswordView());
        }
      }
      loading.value = false;
      Utils.snackBar('Verify', value["message"]);
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void resendOPT(String email) {
    reSendLoading.value = true;
    pinController.value.clear();
    Map data = {
      'email': email,
    };
    authRepo.resendOtp(json.encode(data)).then((value) {
      if (value["success"] == true) {
        otpEnabled.value = true;
        countDownController.start();
      }
      reSendLoading.value = false;
      Utils.snackBar('OTP', value["message"]);
    }).onError((error, stackTrace) {
      reSendLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}
