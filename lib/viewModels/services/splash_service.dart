import 'dart:async';

import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/model/user/user_model.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/view/bottom_bar_view.dart';
import 'package:ez_medrex/view/login_view.dart';
import 'package:ez_medrex/view/onboarding_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/subscription_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashService {
  UserPreferences userPreferences = UserPreferences();
  final userController = Get.put(UserController());
  final BottomBarController bottomBarController =
      Get.put(BottomBarController());
  final authRepo = AuthRepository();
  Future<void> initializeApp(BuildContext context) async {
    userPreferences.getUserToken().then((token) async {
      await userPreferences.removeStoredCreds();
      if (token.isEmpty || token == "null") {
        await Future.delayed(
            const Duration(seconds: 3)); // Simulating splash delay

        bool hasSeenOnboarding = await userPreferences.getOnboardingStatus();

        if (context.mounted) {
          Get.to(
            () =>
                hasSeenOnboarding ? const LoginView() : const OnboardingView(),
          );
        }
      } else {
        Timer(const Duration(seconds: 2), () {
          try {
            authRepo.verifyToken(token.toString()).then((value) {
              if (value["success"]) {
                userController.setUser(UserModel.fromJson(value["data"]));
                notificationONOFF.value =
                    value["data"]["user"]["notificationToggle"];
                Get.put(SubscriptionController());
                bottomBarController.onChange(0);
                Get.to(() => const BottomBarView());
              } else {
                debugPrint(value["message"].toString());
                Get.to(() => const LoginView());
              }
            }).onError((error, stackTrace) {
              Get.to(() => const LoginView());
              debugPrint(error.toString());
            });
          } catch (error) {
            Get.to(() => const LoginView());
            debugPrint(error.toString());
          }
        });
      }
    });
  }
}
