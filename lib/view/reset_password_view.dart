import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/viewModels/controller/forgot_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final forgotPasswordController = Get.put(ForgotPasswordController());
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          leading: GestureDetector(
            onTap: () {
              Get.close(1);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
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
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/logo.png",
                  scale: 1.5,
                ),
              ],
            ),
            30.verticalSpace,
            Expanded(
              child: Container(
                width: 1.sw,
                height: 1.sh,
                decoration: const BoxDecoration(
                  color: Color(0xffEFFCFB),
                  boxShadow: [
                    BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
                  ],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.verticalSpace,
                      Center(
                          child: Text("Change Password",
                              style: AppFonts.heading1)),
                      10.verticalSpace,
                      Center(
                        child: Text("Please enter your new password",
                            style: AppFonts.bodySmall),
                      ),
                      12.verticalSpace,
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              20.verticalSpace,
                              Text("New Password",
                                  style: AppFonts.headingSmall),
                              5.verticalSpace,
                              Obx(() {
                                return AppInput(
                                  controller: forgotPasswordController
                                      .passwordController,
                                  placeHolder: "Enter new password",
                                  horizontalMargin: 0,
                                  verticalPadding: 0,
                                  obscureText: forgotPasswordController
                                      .obscurePassword.value,
                                  postfixIcon: IconButton(
                                    onPressed: () {
                                      forgotPasswordController
                                          .obscurePasswordToggle();
                                    },
                                    icon: Icon(
                                      forgotPasswordController
                                              .obscurePassword.value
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
                              Text("Confirm Password",
                                  style: AppFonts.headingSmall),
                              5.verticalSpace,
                              Obx(() {
                                return AppInput(
                                  controller: forgotPasswordController
                                      .confirmPasswordController,
                                  placeHolder: "Confirm new password",
                                  horizontalMargin: 0,
                                  verticalPadding: 0,
                                  obscureText: forgotPasswordController
                                      .obscureConfirmPassword.value,
                                  postfixIcon: IconButton(
                                    onPressed: () {
                                      forgotPasswordController
                                          .obscureConfirmPasswordToggle();
                                    },
                                    icon: Icon(
                                      forgotPasswordController
                                              .obscureConfirmPassword.value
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
                                        forgotPasswordController
                                            .passwordController.text) {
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
                                    loader: forgotPasswordController
                                        .changePassLoading.value,
                                    callback: () {
                                      if (_formKey.currentState!.validate()) {
                                        forgotPasswordController
                                            .changePassword();
                                      }
                                    },
                                    buttonText: "Continue");
                              }),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
