import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/view/add_credentials_view.dart';
import 'package:ez_medrex/view/home_view.dart';
import 'package:ez_medrex/view/setting_view.dart';
import 'package:ez_medrex/view/subscription_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/socket/socket_controller.dart';
import 'package:ez_medrex/viewModels/controller/subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class BottomBarView extends StatefulWidget {
  const BottomBarView({super.key});

  @override
  State<BottomBarView> createState() => _BottomBarViewState();
}

class _BottomBarViewState extends State<BottomBarView> {
  final BottomBarController bottomBar = Get.put(BottomBarController());
  final SocketController socketController = Get.put(SocketController());
  final UserPreferences userPreferences = Get.put(UserPreferences());
  final SubscriptionController subscriptionController =
      Get.put(SubscriptionController());
  final List screens = [
    const HomeView(),
    const AddCredentialsView(),
    const SettingView(),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {},
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body:
            SafeArea(child: Obx(() => screens[bottomBar.bottomBarIndex.value])),
        floatingActionButton: GestureDetector(
          onTap: () {
            subscriptionController
                .checkSubscriptionStatus()
                .then((status) async {
              if (status) {
                bottomBar.onChange(1);
              } else {
                // Check if the user has stored credentials
                bool hasStoredCreds = await userPreferences.hasStoredCreds();
                if (hasStoredCreds) {
                  if (context.mounted) {
                    showSuccessPopup(
                      context: context,
                      heading: "Alert",
                      title: "Please subscribe to unlock this\nfeature",
                      onTap: () {
                        Get.close(1);
                      },
                    );
                  }
                } else {
                  if (context.mounted) {
                    showInfoPopup(
                      context: context,
                      heading: "Subscription",
                      title:
                          "You can add only one demo credential, which will appear temporarily in the app. To store credentials permanently and add more, please subscribe to our plans.",
                      primaryButtonTitle: "Subscribe",
                      primaryOnTap: () {
                        Get.off(() => const SubscriptionView());
                      },
                      secondaryButtonTitle: "Add",
                      secondaryOnTap: () {
                        Get.close(1);
                        bottomBar.onChange(1);
                      },
                    );
                  }
                }
              }
            });
          },
          child: Container(
            width: 70.w,
            height: 70.h,
            decoration: const BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary,
                  blurRadius: 5,
                  spreadRadius: 8,
                ),
              ],
              color: AppColors.buttonPrimary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0, // Margin around the notch
          color: AppColors.primary,
          surfaceTintColor: Colors.transparent,

          child: Obx(() {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: SvgPicture.asset(
                      "assets/images/home_icon.svg",
                      colorFilter: bottomBar.bottomBarIndex.value == 0
                          ? const ColorFilter.mode(
                              AppColors.buttonPrimary,
                              BlendMode.srcIn,
                            )
                          : const ColorFilter.mode(
                              AppColors.black,
                              BlendMode.srcIn,
                            ),
                    ),
                    onPressed: () {
                      bottomBar.onChange(0);
                    },
                  ),
                  IconButton(
                    icon: SvgPicture.asset(
                      "assets/images/setting-2.svg",
                      colorFilter: bottomBar.bottomBarIndex.value == 2
                          ? const ColorFilter.mode(
                              AppColors.buttonPrimary,
                              BlendMode.srcIn,
                            )
                          : const ColorFilter.mode(
                              AppColors.black,
                              BlendMode.srcIn,
                            ),
                    ),
                    onPressed: () {
                      bottomBar.onChange(2);
                    },
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
