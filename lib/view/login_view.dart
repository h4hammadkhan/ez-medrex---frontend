import 'dart:io';

import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/view/forget_password_view.dart';
import 'package:ez_medrex/view/sign_up_view.dart';
import 'package:ez_medrex/viewModels/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginController loginController = Get.put(LoginController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              100.verticalSpace,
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
              Container(
                width: 1.sw,
                height: MediaQuery.sizeOf(context).height,
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
                  ],
                  color: Color(0xffEFFCFB),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    10.verticalSpace,
                    Center(child: Text("Login", style: AppFonts.heading1)),
                    10.verticalSpace,
                    Center(
                      child: Text("Please enter your credentials to login",
                          style: AppFonts.bodySmall),
                    ),
                    12.verticalSpace,
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Email Address",
                                    style: AppFonts.headingSmall),
                                AppInput(
                                  controller: loginController.emailController,
                                  placeHolder: "Enter your email address",
                                  horizontalMargin: 0,
                                  verticalPadding: 0,
                                  validator: (value) {
                                    if (value == "") {
                                      return "* Required";
                                    } else if (!value!.contains(RegExp(
                                        r'^[a-zA-Z0-9]+([._%#+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$'))) {
                                      return "Please enter a valid email";
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                                Text("Password", style: AppFonts.headingSmall),
                                Obx(() {
                                  return AppInput(
                                    controller:
                                        loginController.passwordController,
                                    placeHolder: "Enter your password",
                                    horizontalMargin: 0,
                                    verticalPadding: 0,
                                    obscureText:
                                        loginController.obscurePassword.value,
                                    postfixIcon: IconButton(
                                      onPressed: () {
                                        loginController.obscurePasswordToggle();
                                      },
                                      icon: Icon(
                                        loginController.obscurePassword.value
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                    ),

                                    validator: (value) {
                                      if (value == "") {
                                        return "* Required";
                                      } else if (value!.length < 8) {
                                        return 'Password must contain at least 8 characters';
                                        // } else if (!Utils.isValidPassword(value)) {
                                        //   return "Must include an uppercase, lowercase, number, and special character (@#\$%^&+!=?*_-)";
                                      } else if (RegExp(
                                        r'(\p{Emoji_Presentation}|\p{Emoji}\uFE0F)',
                                        unicode: true,
                                      ).hasMatch(value)) {
                                        return "Password cannot contain emoji";
                                      } else {
                                        return null;
                                      }
                                    },
                                    // validator: ,
                                  );
                                }),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Obx(() {
                                    return SizedBox(
                                      height: 24.0,
                                      width: 24.0,
                                      child: Checkbox(
                                        value:
                                            loginController.isRememberMe.value,
                                        activeColor: AppColors.buttonPrimary,
                                        onChanged: (va) {
                                          loginController.toggleIsRememberMe();
                                        },
                                      ),
                                    );
                                  }),
                                  5.horizontalSpace,
                                  Text("Remember Me?",
                                      style: AppFonts.lexend(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff4F4F4F))),
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => const ForgetPasswordView());
                                },
                                child: Text("Forget Password?",
                                    style: AppFonts.lexend(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xff4F4F4F))),
                              ),
                            ],
                          ),
                          20.verticalSpace,
                          Obx(() {
                            return CustomButtom(
                              width: 1.sw,
                              loader: loginController.loading.value,
                              callback: () {
                                if (_formKey.currentState!.validate()) {
                                  loginController.loginApi(context);
                                }
                              },
                              buttonText: "Login",
                            );
                          }),
                          20.verticalSpace,
                          Center(
                            child: Text(
                              "OR",
                              style: AppFonts.lexend(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff3D3D3D),
                              ),
                            ),
                          ),
                          10.verticalSpace,
                          Row(
                            mainAxisAlignment: Platform.isIOS
                                ? MainAxisAlignment.spaceEvenly
                                : MainAxisAlignment.center,
                            children: [
                              if (Platform.isIOS)
                                GestureDetector(
                                  onTap: () {
                                    loginController.appleLogin(context);
                                  },
                                  child: Container(
                                    height: 66.h,
                                    width: 102.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.r),
                                      color: const Color(0xffC1EAE6),
                                    ),
                                    child: SvgPicture.asset(
                                      "assets/images/apple_icon.svg",
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                ),
                              GestureDetector(
                                onTap: () {
                                  loginController.googleLogin(context);
                                },
                                child: Container(
                                  height: 66.h,
                                  width: 102.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    color: const Color(0xffC1EAE6),
                                  ),
                                  child: SvgPicture.asset(
                                    "assets/images/Google_icon.svg",
                                    fit: BoxFit.scaleDown,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          40.verticalSpace, // original padding
                          // 100.verticalSpace, // teperary padding
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                Get.to(() => const SignUpView());
                              },
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Don't have an account?",
                                      style: AppFonts.lexend(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xff3D3D3D),
                                      ),
                                    ),
                                    TextSpan(
                                      text: ' Signup',
                                      style: AppFonts.lexend(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xff3D3D3D),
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
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
