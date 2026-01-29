import 'dart:io';

import 'package:ez_medrex/res/assets/assets_icons.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/view/login_view.dart';
import 'package:ez_medrex/viewModels/controller/create_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class CreateProfileView extends StatefulWidget {
  final bool fromSocilaLogin;
  const CreateProfileView({super.key, this.fromSocilaLogin = false});

  @override
  State<CreateProfileView> createState() => _CreateProfileViewState();
}

class _CreateProfileViewState extends State<CreateProfileView> {
  final createProfileController = Get.put(CreateProfileController());

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            showPermissionPopup(
              context: context,
              heading: "Logout?",
              title: "Are you sure you want to\nlogout?",
              onClose: () {
                Get.close(1);
              },
              onSubmit: () {
                Get.offUntil(
                  GetPageRoute(
                    page: () {
                      return const LoginView();
                    },
                  ),
                  (route) => route.settings.name == "/loginview",
                );
              },
            );
            // Get.close(1);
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
        centerTitle: true,
        title: Text(
          "Create Profile",
          style: AppFonts.lexend(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: const Color(0xff3D3D3D),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            30.verticalSpace,
            Center(
              child: Obx(() {
                return Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomRight,
                  children: [
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            createProfileController.getImages();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            width: 100.w,
                            height: 100.h,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.primaryMainGradient,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.background,
                                image:
                                    createProfileController.file.value.path ==
                                            ""
                                        ? createProfileController.userController
                                            .getProfileImage()
                                        : DecorationImage(
                                            image: FileImage(
                                              File(
                                                createProfileController
                                                    .file.value.path
                                                    .toString(),
                                              ),
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      child: GestureDetector(
                        onTap: () {
                          createProfileController.getImages(oepnCamera: true);
                        },
                        child: SvgPicture.asset(
                          "assets/images/camera.svg",
                        ),
                      ),
                    )
                  ],
                );
              }),
            ),
            20.verticalSpace,
            const Center(
              child: Text(
                "Upload Profile Image",
                style: TextStyle(color: AppColors.textFieldHint),
              ),
            ),
            20.verticalSpace,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("First Name", style: AppFonts.headingSmall),
                    AppInput(
                      controller:
                          createProfileController.firstNameController.value,
                      placeHolder: "Enter your first name",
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
                    Text("Middle Name", style: AppFonts.headingSmall),
                    AppInput(
                      controller: createProfileController
                          .middleNamepasswordController.value,
                      placeHolder: "Enter your middle name",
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
                    Text("Last Name", style: AppFonts.headingSmall),
                    AppInput(
                      controller: createProfileController
                          .lastNamepasswordController.value,
                      placeHolder: "Enter your last name",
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
                    Text("Phone Number", style: AppFonts.headingSmall),
                    AppInput(
                      keyboardType: const TextInputType.numberWithOptions(),
                      controller:
                          createProfileController.phoneNumberController.value,
                      placeHolder: "Enter your phone number",
                      horizontalMargin: 0,
                      verticalPadding: 0,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "* Required";
                        } else if (!RegExp(r'^\d{8,15}$').hasMatch(value)) {
                          return 'Phone Number must contain at least 8 to 15 digits';
                        }
                        return null;
                      },
                    ),
                    Text("Date Of Birth", style: AppFonts.headingSmall),
                    AppInput(
                      controller: createProfileController.dobController.value,
                      placeHolder: "Select your date of birth",
                      horizontalMargin: 0,
                      readOnly: true,
                      verticalPadding: 0,
                      postfixIcon: GestureDetector(
                        onTap: () {
                          Utils.selectDate(context,
                              createProfileController.dobController.value,
                              firstDate: DateTime(1910));
                        },
                        child: SvgPicture.asset(
                          AssetsIcons.calendarSvg,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "* Required";
                        } else {
                          return null;
                        }
                      },
                    ),
                    Center(
                      child: Obx(() {
                        return CustomButtom(
                          loader: createProfileController.loading.value,
                          width: 1.sw,
                          callback: () {
                            if (_formKey.currentState!.validate()) {
                              // if (createProfileController.file.value.path != "") {
                              createProfileController.createProfile();
                              // } else {
                              //   Utils.snackBar(
                              //       "Create Profile", "Profile Image is Required");
                              // }
                            }
                          },
                          buttonText: "Create Profile",
                        );
                      }),
                    ),
                    10.verticalSpace,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
