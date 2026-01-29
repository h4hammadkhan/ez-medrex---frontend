import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/viewModels/controller/signup_controller.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final signupController = Get.put(SignUpController());
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            100.verticalSpace,
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Image.asset(
            //       "assets/images/logo.png",
            //       scale: 1.5,
            //     ),
            //   ],
            // ),
            30.verticalSpace,
            Expanded(
              child: Container(
                width: 1.sw,
                height: 1.sh,
                decoration: const BoxDecoration(
                    boxShadow: [
                      BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
                    ],
                    color: Color(0xffEFFCFB),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20))),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      10.verticalSpace,
                      Center(child: Text("Sign up", style: AppFonts.heading1)),
                      10.verticalSpace,
                      Center(
                        child: Text("Please enter your details to signup",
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
                              Text("Email Address",
                                  style: AppFonts.headingSmall),
                              AppInput(
                                placeHolder: "Enter your email address",
                                horizontalMargin: 0,
                                verticalPadding: 0,
                                controller: signupController.emailController,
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
                                  placeHolder: "Enter your password",
                                  horizontalMargin: 0,
                                  verticalPadding: 0,
                                  controller:
                                      signupController.passwordController,
                                  obscureText:
                                      signupController.obscurePassword.value,
                                  postfixIcon: IconButton(
                                    onPressed: () {
                                      signupController.obscurePasswordToggle();
                                    },
                                    icon: Icon(
                                      signupController.obscurePassword.value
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
                              Obx(() {
                                return AppInput(
                                  placeHolder: "Confirm your password",
                                  horizontalMargin: 0,
                                  verticalPadding: 0,
                                  controller: signupController
                                      .confirmPasswordController,
                                  obscureText: signupController
                                      .obscureConfirmPassword.value,
                                  postfixIcon: IconButton(
                                    onPressed: () {
                                      signupController
                                          .obscureConfirmPasswordToggle();
                                    },
                                    icon: Icon(
                                      signupController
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
                                        signupController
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
                              Row(
                                children: [
                                  Obx(() {
                                    return SizedBox(
                                      height: 24.0,
                                      width: 24.0,
                                      child: Checkbox(
                                        value: signupController
                                            .privacyPolicyCheck.value,
                                        activeColor: AppColors.buttonPrimary,
                                        onChanged: (va) {
                                          signupController
                                              .privacyPolicyCheck.value = va!;
                                        },
                                      ),
                                    );
                                  }),
                                  5.horizontalSpace,
                                  SizedBox(
                                    width: 0.8.sw,
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                "By continuing you accept our",
                                            style: AppFonts.lexend(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w300,
                                              color: const Color(0xff3D3D3D),
                                            ),
                                          ),
                                          TextSpan(
                                            text: ' Privacy Policy',
                                            style: AppFonts.lexend(
                                              decoration:
                                                  TextDecoration.underline,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xff3D3D3D),
                                            ),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                signupController.urlLaunch(
                                                    "https://ezmedrex.com/privacy-policy/");
                                              },
                                          ),
                                          TextSpan(
                                            text: ' and',
                                            style: AppFonts.lexend(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w300,
                                              color: const Color(0xff3D3D3D),
                                            ),
                                          ),
                                          TextSpan(
                                            text: ' Terms of Use',
                                            style: AppFonts.lexend(
                                              decoration:
                                                  TextDecoration.underline,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xff3D3D3D),
                                            ),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                signupController.urlLaunch(
                                                    "https://ezmedrex.com/terms-conditions/");
                                              },
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              20.verticalSpace,
                              Obx(() {
                                return CustomButtom(
                                    loader: signupController.loading.value,
                                    width: 1.sw,
                                    callback: () {
                                      if (_formKey.currentState!.validate()) {
                                        if (signupController
                                            .privacyPolicyCheck.value) {
                                          signupController.signupApi();
                                        } else {
                                          Utils.snackBar(
                                            "Sign-up",
                                            "Please accept the privacy policy and terms of use",
                                          );
                                        }
                                      }
                                      // Get.to(() => const OtpView());
                                    },
                                    buttonText: "Sign up");
                              }),
                              20.verticalSpace,
                              // Center(
                              //   child: Text(
                              //     "OR",
                              //     style: AppFonts.lexend(
                              //       fontSize: 14,
                              //       fontWeight: FontWeight.w400,
                              //       color: const Color(0xff3D3D3D),
                              //     ),
                              //   ),
                              // ),
                              // 10.verticalSpace,
                              // Row(
                              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              //   children: [
                              //     Container(
                              //       height: 66.h,
                              //       width: 102.w,
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(10.r),
                              //         color: const Color(0xffC1EAE6),
                              //       ),
                              //       child: SvgPicture.asset(
                              //         "assets/images/apple_icon.svg",
                              //         fit: BoxFit.scaleDown,
                              //       ),
                              //     ),
                              //     Container(
                              //       height: 66.h,
                              //       width: 102.w,
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(10.r),
                              //         color: const Color(0xffC1EAE6),
                              //       ),
                              //       child: SvgPicture.asset(
                              //         "assets/images/Google_icon.svg",
                              //         fit: BoxFit.scaleDown,
                              //       ),
                              //     ),
                              //     Container(
                              //       height: 66.h,
                              //       width: 102.w,
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(10.r),
                              //         color: const Color(0xffC1EAE6),
                              //       ),
                              //       child: SvgPicture.asset(
                              //         "assets/images/facebook_icon.svg",
                              //         fit: BoxFit.scaleDown,
                              //       ),
                              //     ),
                              //   ],
                              // ),

                              100.verticalSpace,
                              Center(
                                  child: GestureDetector(
                                onTap: () {
                                  signupController.navigateToLogin();
                                },
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Already have an account?",
                                        style: AppFonts.lexend(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff3D3D3D),
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' Login',
                                        style: AppFonts.lexend(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(0xff3D3D3D),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ))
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
