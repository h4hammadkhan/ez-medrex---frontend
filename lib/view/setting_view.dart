import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/view/change_password_view.dart';
import 'package:ez_medrex/view/help_and_feedback_view.dart';
import 'package:ez_medrex/view/privacy_and_policy_view.dart';
import 'package:ez_medrex/view/profile_view.dart';
import 'package:ez_medrex/view/subscription_view.dart';
import 'package:ez_medrex/view/terms_and_conditions_view.dart';
import 'package:ez_medrex/viewModels/controller/setting_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingView extends StatefulWidget {
  const SettingView({super.key});

  @override
  State<SettingView> createState() => _SettingViewState();
}

class _SettingViewState extends State<SettingView> {
  final SettingController settingController = Get.put(SettingController());
  final UserController userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            10.verticalSpace,
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                children: [
                  SizedBox(
                    width: 1.sw,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProfileView(),
                                ));
                          },
                          child: Container(
                            width: 80.w,
                            height: 80.h,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              shape: BoxShape.circle,
                              gradient: AppColors.primaryGradient,
                              border: Border.all(
                                  color: AppColors.primaryLittleDark),
                            ),
                            child: Container(
                              height: 100.w,
                              width: 100.h,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                gradient: AppColors.primaryMainGradientLight,
                                border: Border.all(
                                    color: AppColors.primaryLittleDark),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  image: userController.getProfileImage(),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 70.w),
                          child: Text(
                            "Settings",
                            style: GoogleFonts.inter(
                                fontSize: 24.sp, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Notifications Toggle
                  20.verticalSpace,
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        10.r,
                      ),
                    ),
                    child: ListTile(
                      splashColor: Colors.red,
                      leading: SvgPicture.asset(
                          "assets/images/notification-bing.svg"),
                      title: Text(
                        'Notifications',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      trailing: Container(
                        width: 40.w,
                        height: 22.h,
                        alignment: Alignment.centerRight,
                        child: Obx(() {
                          return AnimatedToggleSwitch<bool>.dual(
                            current: notificationONOFF.value,
                            first: false,
                            second: true,
                            spacing: 0.0,
                            onChanged: (i) async {
                              settingController.toggleNotification();
                            },
                            loading: settingController.loader.value,
                            style: ToggleStyle(
                                backgroundColor: AppColors.buttonPrimary,
                                borderColor: AppColors.buttonPrimary,
                                indicatorColor: Colors.white,
                                indicatorBoxShadow: [
                                  const BoxShadow(
                                    blurStyle: BlurStyle.outer,
                                    color: Colors.grey,
                                    blurRadius: 5,
                                    spreadRadius: 1,
                                  )
                                ],
                                indicatorBorderRadius:
                                    BorderRadius.circular(100.r),
                                indicatorBorder: Border.all(
                                  color: Colors.white,
                                )),
                            onTap: (props) async {
                              settingController.toggleNotification();
                            },
                            loadingIconBuilder: (context, global) {
                              return Padding(
                                padding: EdgeInsets.all(3.r),
                                child: const CircularProgressIndicator(
                                  color: AppColors.buttonPrimary,
                                  strokeWidth: 2,
                                ),
                              );
                            },
                          );

                          // CupertinoSwitch(
                          //   thumbColor: AppColors.primary,
                          //   value: notificationONOFF.value,
                          //   onChanged: (value) {
                          //     settingController.toggleNotification(context);
                          //   },
                          //   // activeTrackColor: AppColors.buttonPrimary,
                          //   // inactiveTrackColor: AppColors.buttonPrimary,
                          // );
                        }),
                      ),
                    ),
                  ),
                  10.verticalSpace,

                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        10.r,
                      ),
                    ),
                    child: ListTile(
                      leading:
                          SvgPicture.asset("assets/images/subscription.svg"),
                      title: Text(
                        'Subscription',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        // Navigate to Change Password screen
                        Get.to(() => const SubscriptionView());
                      },
                    ),
                  ),

                  10.verticalSpace,
                  // Change Password
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        10.r,
                      ),
                    ),
                    child: ListTile(
                      leading: SvgPicture.asset("assets/images/lock.svg"),
                      title: Text(
                        'Change Password',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        // Navigate to Change Password screen
                        Get.to(() => const ChangePasswordView());
                      },
                    ),
                  ),
                  10.verticalSpace,

                  // Terms & Conditions
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        10.r,
                      ),
                    ),
                    child: ListTile(
                      leading: SvgPicture.asset("assets/images/note.svg"),
                      title: Text(
                        'Terms & Conditions',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        // Navigate to Terms & Conditions screen
                        Get.to(() => const TermsAndConditionsView());
                      },
                    ),
                  ),
                  10.verticalSpace,

                  // Privacy Policy
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        10.r,
                      ),
                    ),
                    child: ListTile(
                      leading:
                          SvgPicture.asset("assets/images/document-text.svg"),
                      title: Text(
                        'Privacy Policy',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        // Navigate to Privacy Policy screen
                        Get.to(() => const PrivacyAndPolicyView());
                      },
                    ),
                  ),
                  10.verticalSpace,

                  // Help & Feedback
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        10.r,
                      ),
                    ),
                    child: ListTile(
                      leading:
                          SvgPicture.asset("assets/images/document-text.svg"),
                      title: Text(
                        'Help & Feedback',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        // Navigate to Help & Feedback screen
                        Get.to(() => const HelpAndFeedbackView());
                      },
                    ),
                  ),
                  10.verticalSpace,

                  // Logout
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        10.r,
                      ),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.logout,
                      ),
                      title: Text(
                        'Logout',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        showPermissionPopup(
                          context: context,
                          heading: "Logout?",
                          title: "Are you sure you want to\nlogout?",
                          onClose: () {
                            Get.close(1);
                          },
                          onSubmit: () {
                            Get.close(1);
                           
                            settingController.logoutApi(context);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonPrimary,
                  minimumSize:
                      const Size(double.infinity, 50), // Full-width button
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Handle delete account action
                  showPermissionPopup(
                    context: context,
                    heading: "Delete Account?",
                    title: "Are you sure you want to\ndelete your account?",
                    onClose: () {
                      Get.close(1);
                    },
                    onSubmit: () {
                      Get.close(1);
                      settingController.deleteAccount(context);
                    },
                  );
                },
                icon: Image.asset(
                  "assets/images/trash.png",
                  color: Colors.white,
                ),
                label: const Text(
                  'Delete Account',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            30.verticalSpace,
          ],
        ),
      ),
    );
  }
}
