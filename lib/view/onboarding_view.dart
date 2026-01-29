import 'package:ez_medrex/viewModels/controller/onboarding_controller.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final OnboardingController onboardingController =
      Get.put(OnboardingController());
  final List<Map<String, String>> onboardingData = [
    {
      "title": "EZ MEDREX",
      "description":
          "Easily store, manage, and access your medical credentials securely in one place. Stay organized and stress-free with EZ Medrex!",
      "image": "assets/images/onboarding_1.png"
    },
    {
      "title": "EZ MEDREX",
      "description":
          "No more forgotten logins! Quickly retrieve your medical credentials whenever you need them, all in a secure and user-friendly app.",
      "image": "assets/images/onboarding_2.png"
    },
    {
      "title": "EZ MEDREX",
      "description":
          "Take control of your healthcare access! Store URLs, usernames, and passwords safely—ready whenever you need them, hassle-free.",
      "image": "assets/images/onboarding_3.png"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          80.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() {
                  return Row(
                    children: List.generate(
                      onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width:
                            onboardingController.state.value == index ? 40 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: onboardingController.state.value == index
                              ? AppColors.buttonPrimary
                              : AppColors.textHint,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  );
                }),
                TextButton(
                  onPressed: onboardingController.skip,
                  child: const Text("Skip",
                      style: TextStyle(color: AppColors.black, fontSize: 16)),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 500,
            child: PageView.builder(
              controller: onboardingController.pageController,
              itemCount: onboardingData.length,
              onPageChanged: (index) => onboardingController.setPage(index),
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),
                    Image.asset(onboardingData[index]['image']!, height: 300),
                    const SizedBox(height: 40),
                    Text(
                      onboardingData[index]['title']!,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        onboardingData[index]['description']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 16, color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          20.verticalSpace,
          CustomButtom(
            callback: onboardingController.nextPage,
            buttonText: "Next",
          ),
        ],
      ),
    );
  }
}
