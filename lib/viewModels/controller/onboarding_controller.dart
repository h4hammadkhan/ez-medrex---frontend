import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/view/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  OnboardingController();

  final PageController pageController = PageController();
  final UserPreferences userPreferences = UserPreferences();
  RxInt state = 0.obs;

  void setPage(int index) {
    state.value = index;
  }

  void nextPage() async {
    if (state.value < 2) {
      pageController.animateToPage(
        state.value + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      state.value++;
    } else {
      // await OnboardingService.completeOnboarding();
      await userPreferences.saveOnboardingStatus(true);

      Get.to(() => const LoginView());
    }
  }

  void skip() async {
    // await OnboardingService.completeOnboarding();
    await userPreferences.saveOnboardingStatus(true);

    Get.to(() => const LoginView());
  }
}
