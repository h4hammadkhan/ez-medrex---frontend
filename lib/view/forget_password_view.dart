import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/viewModels/controller/forgot_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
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
          leading: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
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
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))),
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        20.verticalSpace,
                        Center(child: Text("Forget Password", style: AppFonts.heading1)),
                        10.verticalSpace,
                        Center(
                          child: Text("Please enter your email to reset your\npassword", style: AppFonts.bodySmall),
                        ),
                        12.verticalSpace,
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              20.verticalSpace,
                              Text("Email Address", style: AppFonts.headingSmall),
                              5.verticalSpace,
                              AppInput(
                                controller: forgotPasswordController.emailController,
                                placeHolder: "Enter your email address",
                                horizontalMargin: 0,
                                verticalPadding: 0,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "* Required";
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              10.verticalSpace,
                              Obx(() {
                                return CustomButtom(
                                    width: 1.sw,
                                    loader: forgotPasswordController.loading.value,
                                    callback: () {
                                      if (_formKey.currentState!.validate()) {
                                        forgotPasswordController.forgotPassword();
                                      }
                                    },
                                    buttonText: "Continue");
                              }),
                            ],
                          ),
                        ),
                      ],
                    ),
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
