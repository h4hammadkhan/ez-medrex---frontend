import 'dart:convert';

import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/login_view.dart';
import 'package:ez_medrex/view/otp_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SignUpController extends GetxController {
  final authRepo = AuthRepository();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  UserPreferences userPreferences = UserPreferences();

  RxBool loading = false.obs;
  RxBool privacyPolicyCheck = false.obs;

  RxBool obscurePassword = true.obs;
  RxBool obscureConfirmPassword = true.obs;

  void obscurePasswordToggle() {
    obscurePassword.value = !obscurePassword.value;
  }

  void obscureConfirmPasswordToggle() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void navigateToLogin() {
    Get.to(() => const LoginView());
  }

  Future<void> urlLaunch(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  void signupApi() {
    loading.value = true;
    Map data = {
      'email': emailController.text,
      'password': passwordController.text,
      'role': "user"
    };

    authRepo.signupApi(json.encode(data)).then((value) {
      if (value["success"] == true) {
        userPreferences.saveUserId(value["data"]["user"]["_id"]);
        Utils.snackBar('SignUp', value["message"]);
        loading.value = false;
        Get.delete<SignUpController>();
        Get.to(() => OtpView(
              userEmail: emailController.text,
            ));
      } else {
        loading.value = false;
        Utils.snackBar('SignUp', value["message"]);
      }
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
      debugPrint(error.toString());
    });
  }
}
