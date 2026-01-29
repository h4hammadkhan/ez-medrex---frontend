import 'dart:io';

import 'package:ez_medrex/res/assets/assets_icons.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/viewModels/controller/edit_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final EditProfileController editProfileController =
      Get.put(EditProfileController());
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    editProfileController.setData();
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<EditProfileController>();
    super.dispose();
  }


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
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: AppColors.buttonPrimary),
                            ),
                            child: SvgPicture.asset(
                              "assets/images/Union.svg",
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 85.w),
                          child: Text(
                            "Edit Profile",
                            style: GoogleFonts.inter(
                                fontSize: 24.sp, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                  20.verticalSpace,
                  Obx(() {
                    return Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.bottomRight,
                        children: [
                          GestureDetector(
                            onTap: () {
                              editProfileController.getImages();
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
                                      editProfileController.file.value.path ==
                                              ""
                                          ? editProfileController.userController
                                              .getProfileImage()
                                          : DecorationImage(
                                              image: FileImage(
                                                File(
                                                  editProfileController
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
                          Positioned(
                            child: GestureDetector(
                              onTap: () {
                                editProfileController.getImages(
                                    oepnCamera: true);
                              },
                              child: SvgPicture.asset(
                                "assets/images/camera.svg",
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  }),
                  20.verticalSpace,
                  const Center(
                    child: Text(
                      "Upload Profile Image",
                      style: TextStyle(color: AppColors.textFieldHint),
                    ),
                  ),
                  30.verticalSpace,
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("First Name", style: AppFonts.headingSmall),
                        AppInput(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "* Required";
                            } else {
                              return null;
                            }
                          },
                          placeHolder: "Enter your first name",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          controller:
                              editProfileController.firstNameController.value,
                        ),
                        Text("Middle Name", style: AppFonts.headingSmall),
                        AppInput(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "* Required";
                            } else {
                              return null;
                            }
                          },
                          placeHolder: "Enter your middle name",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          controller: editProfileController
                              .middleNamepasswordController.value,
                        ),
                        Text("Last Name", style: AppFonts.headingSmall),
                        AppInput(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "* Required";
                            } else {
                              return null;
                            }
                          },
                          placeHolder: "Enter your last name",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          controller: editProfileController
                              .lastNamepasswordController.value,
                        ),
                        Text("Phone Number", style: AppFonts.headingSmall),
                        AppInput(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "* Required";
                            } else if (!RegExp(r'^\d{8,15}$').hasMatch(value)) {
                              return 'Phone Number must contain at least 8 to 15 digits';
                            }
                            return null;
                          },
                          placeHolder: "Enter your phone number",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          controller:
                              editProfileController.phoneNumberController.value,
                        ),
                        Text(
                          "Date Of Birth",
                          style: AppFonts.headingSmall,
                        ),
                        AppInput(
                          placeHolder: "Select your date of birth",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          readOnly: true,
                          controller: editProfileController.dobController.value,
                          postfixIcon: GestureDetector(
                            onTap: () {
                              Utils.selectDate(context,
                                  editProfileController.dobController.value,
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
                      ],
                    ),
                  ),
                  20.verticalSpace,
                  Obx(() {
                    return CustomButtom(
                      loader: editProfileController.loading.value,
                      width: 1.sw,
                      callback: () {
                        if (_formKey.currentState!.validate()) {
                          editProfileController.editProfile();
                        }
                      },
                      buttonText: "Save",
                    );
                  }),
                ],
              ),
            ),
            30.verticalSpace,
          ],
        ),
      ),
    );
  }
}
