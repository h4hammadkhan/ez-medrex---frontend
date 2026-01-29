import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/view/profile_view.dart';
import 'package:ez_medrex/viewModels/controller/credentials/credentials_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AddCredentialsView extends StatefulWidget {
  const AddCredentialsView({super.key});

  @override
  State<AddCredentialsView> createState() => _AddCredentialsViewState();
}

class _AddCredentialsViewState extends State<AddCredentialsView> {
  final credsController = Get.put(CredsController());
  final UserController userController = Get.find<UserController>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Obx(() {
          return Column(
            children: [
              30.verticalSpace,
              Expanded(
                child: Form(
                  key: _formKey,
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
                                    gradient:
                                        AppColors.primaryMainGradientLight,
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
                              padding: EdgeInsets.only(left: 20.w),
                              child: Text(
                                "Add Credentials",
                                style: GoogleFonts.inter(
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Notifications Toggle
                      30.verticalSpace,
                      Text("Title", style: AppFonts.headingSmall),
                      AppInput(
                        controller: credsController.titleController,
                        placeHolder: "Enter title of medical record",
                        horizontalMargin: 0,
                        verticalPadding: 0,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Title required";
                          }
                          return null;
                        },
                      ),
                      Text("Portal URL", style: AppFonts.headingSmall),
                      AppInput(
                        controller: credsController.portalUrlController,
                        placeHolder: "https://example.com",
                        isAutoValidate: false,
                        horizontalMargin: 0,
                        verticalPadding: 0,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Url required";
                          } else if (!RegExp(
                                  r"^(https?:\/\/)" // require http or https
                                  r"([\w\-]+\.)+[a-zA-Z]{2,}" // domain name
                                  r"(:\d+)?" // optional port
                                  r"(\/[\w\-._~:\/?#[\]@!$&\'()*+,;=]*)?$" // path/query/etc.
                                  )
                              .hasMatch(value)) {
                            return "Invalid URL format";
                          }
                          return null;
                        },
                      ),
                      Text("User Name", style: AppFonts.headingSmall),
                      AppInput(
                        controller: credsController.userNameController,
                        placeHolder: "Enter user name",
                        horizontalMargin: 0,
                        verticalPadding: 0,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Username required";
                          } else if (RegExp(
                            r'(\p{Emoji_Presentation}|\p{Emoji}\uFE0F)',
                            unicode: true,
                          ).hasMatch(value)) {
                            return "Username cannot contain emoji";
                          }
                          return null;
                        },
                      ),
                      Text("Password", style: AppFonts.headingSmall),
                      Obx(() {
                        return AppInput(
                          controller: credsController.passwordController,
                          placeHolder: "Enter password",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          obscureText: credsController.obscurePassword.value,
                          postfixIcon: IconButton(
                            onPressed: () {
                              credsController.obscurePasswordToggle();
                            },
                            icon: Icon(
                              credsController.obscurePassword.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Password required";
                            } else if (RegExp(
                              r'(\p{Emoji_Presentation}|\p{Emoji}\uFE0F)',
                              unicode: true,
                            ).hasMatch(value)) {
                              return "Password cannot contain emoji";
                            }
                            return null;
                          },
                        );
                      }),
                      10.verticalSpace,
                      Center(
                        child: CustomButtom(
                          width: 1.sw,
                          loader: credsController.isLoading.value,
                          callback: () {
                            if (_formKey.currentState!.validate()) {
                              credsController.createCredentials(context);
                            }
                          },
                          buttonText: "Save",
                        ),
                      ),

                      200.verticalSpace,
                    ],
                  ),
                ),
              ),
            ],
          );
        }));
  }
}
