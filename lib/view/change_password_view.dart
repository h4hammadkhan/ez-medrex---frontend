import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/viewModels/controller/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final SettingController settingController = Get.put(SettingController());
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: Column(
        children: [
          40.verticalSpace,
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              children: [
                20.verticalSpace,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.buttonPrimary),
                        ),
                        child: SvgPicture.asset(
                          "assets/images/Union.svg",
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                    30.horizontalSpace,
                    Column(
                      children: [
                        Center(
                            child: Text("Change Password",
                                style: AppFonts.heading1)),
                        10.verticalSpace,
                        Center(
                          child: Text("Please enter your new password",
                              style: AppFonts.bodySmall),
                        ),
                      ],
                    ),
                  ],
                ),
                12.verticalSpace,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        20.verticalSpace,
                        Text(
                          "Old Password",
                          style: AppFonts.headingSmall,
                        ),
                        5.verticalSpace,
                        Obx(() {
                          return AppInput(
                            placeHolder: "Enter old password",
                            horizontalMargin: 0,
                            verticalPadding: 0,
                            controller: settingController.oldPasswordEditing,
                            obscureText:
                                settingController.obscureOldPassword.value,
                            postfixIcon: IconButton(
                              onPressed: () {
                                settingController.obscureOldPasswordToggle();
                              },
                              icon: Icon(
                                settingController.obscureOldPassword.value
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),
                            validator: (value) {
                              if (value == "") {
                                return "* Required";
                              } else if (value!.length < 8) {
                                return 'Password must contain at least 8 characters';
                              } else if (!Utils.isValidPassword(value)) {
                                return "Must include an uppercase, lowercase, number, and special character (@#\$%^&+!=?*_-)";
                              } else if (RegExp(
                                r'(\p{Emoji_Presentation}|\p{Emoji}\uFE0F)',
                                unicode: true,
                              ).hasMatch(value)) {
                                return "Password cannot contain emoji";
                              } else {
                                return null;
                              }
                            },
                          );
                        }),
                        Text(
                          "New Password",
                          style: AppFonts.headingSmall,
                        ),
                        5.verticalSpace,
                        Obx(() {
                          return AppInput(
                            placeHolder: "Enter new password",
                            horizontalMargin: 0,
                            verticalPadding: 0,
                            controller: settingController.newPasswordEditing,
                            obscureText:
                                settingController.obscurePassword.value,
                            postfixIcon: IconButton(
                              onPressed: () {
                                settingController.obscurePasswordToggle();
                              },
                              icon: Icon(
                                settingController.obscurePassword.value
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),
                            validator: (value) {
                              if (value == "") {
                                return "* Required";
                              } else if (value!.length < 8) {
                                return 'Password must contain at least 8 characters';
                              } else if (!Utils.isValidPassword(value)) {
                                return "Must include an uppercase, lowercase, number, and special character (@#\$%^&+!=?*_-)";
                              } else if (RegExp(
                                r'(\p{Emoji_Presentation}|\p{Emoji}\uFE0F)',
                                unicode: true,
                              ).hasMatch(value)) {
                                return "Password cannot contain emoji";
                              } else {
                                return null;
                              }
                            },
                          );
                        }),
                        Text(
                          "Confirm Password",
                          style: AppFonts.headingSmall,
                        ),
                        5.verticalSpace,
                        Obx(() {
                          return AppInput(
                            placeHolder: "Confirm new password",
                            horizontalMargin: 0,
                            verticalPadding: 0,
                            controller:
                                settingController.confirmPasswordEditing,
                            obscureText:
                                settingController.obscureConfirmPassword.value,
                            postfixIcon: IconButton(
                              onPressed: () {
                                settingController
                                    .obscureConfirmPasswordToggle();
                              },
                              icon: Icon(
                                settingController.obscureConfirmPassword.value
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),
                            validator: (value) {
                              if (value == "") {
                                return "* Required";
                              } else if (value!.length < 8) {
                                return 'Password must contain at least 8 characters';
                              } else if (value !=
                                  settingController.newPasswordEditing.text) {
                                return 'Password doesn\'t match';
                              } else if (!Utils.isValidPassword(value)) {
                                return "Must include an uppercase, lowercase, number, and special character (@#\$%^&+!=?*_-)";
                              } else if (RegExp(
                                r'(\p{Emoji_Presentation}|\p{Emoji}\uFE0F)',
                                unicode: true,
                              ).hasMatch(value)) {
                                return "Password cannot contain emoji";
                              } else {
                                return null;
                              }
                            },
                          );
                        }),
                        10.verticalSpace,
                        Obx(() {
                          return CustomButtom(
                            width: 1.sw,
                            loader: settingController.passwordLoader.value,
                            callback: () {
                              if (_formKey.currentState!.validate()) {
                                settingController.changePassword(context);
                              }
                            },
                            buttonText: "Continue",
                          );
                        }),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
