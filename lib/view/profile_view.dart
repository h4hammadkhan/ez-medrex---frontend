import 'package:ez_medrex/model/user/user_model.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_outline_button.dart';
import 'package:ez_medrex/view/create_and_edit_security_question_view.dart';
import 'package:ez_medrex/view/edit_profile_view.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final UserController userController = Get.put(UserController());
  @override
  Widget build(BuildContext context) {
    UserModel user = userController.user.value;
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
                          padding: EdgeInsets.only(left: 115.w),
                          child: Text(
                            "Profile",
                            style: GoogleFonts.inter(
                                fontSize: 24.sp, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // // Notifications Toggle
                  20.verticalSpace,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 90.r,
                        height: 90.r,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          shape: BoxShape.circle,
                          gradient: AppColors.primaryGradient,
                          border:
                              Border.all(color: AppColors.primaryLittleDark),
                        ),
                        child: Container(
                          height: 100.w,
                          width: 100.h,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryMainGradientLight,
                            border:
                                Border.all(color: AppColors.primaryLittleDark),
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
                    ],
                  ),
                  Center(
                    child: Text(
                      "${user.user?.firstName} ${user.user?.middleName} ${user.user?.lastName}",
                      style: GoogleFonts.lexend(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  10.verticalSpace,
                  // ListTile(
                  //   contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                  //   splashColor: Colors.red,
                  //   title: Text(
                  //     'Gender',
                  //     style: GoogleFonts.lexend(
                  //       fontSize: 16.sp,
                  //       fontWeight: FontWeight.w500,
                  //     ),
                  //   ),
                  //   trailing: Text(
                  //     'Male',
                  //     style: GoogleFonts.lexend(
                  //         fontSize: 16.sp,
                  //         fontWeight: FontWeight.w400,
                  //         color: AppColors.textSecondary),
                  //   ),
                  // ),
                  // const Divider(
                  //   color: AppColors.buttonPrimary,
                  //   thickness: 0.8,
                  // ),
                  // Change Password
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                    title: Text(
                      'DOB',
                      style: GoogleFonts.lexend(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Text(
                      user.user?.dob.toString() ?? "",
                      style: GoogleFonts.lexend(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary),
                    ),
                  ),
                  // const Divider(
                  //   color: AppColors.buttonPrimary,
                  //   thickness: 0.8,
                  // ),

                  // // Terms & Conditions
                  // ListTile(
                  //   contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                  //   title: Text(
                  //     'Age',
                  //     style: GoogleFonts.lexend(
                  //       fontSize: 16.sp,
                  //       fontWeight: FontWeight.w500,
                  //     ),
                  //   ),
                  //   trailing: Text(
                  //     '18 years old',
                  //     style: GoogleFonts.lexend(
                  //         fontSize: 16.sp,
                  //         fontWeight: FontWeight.w400,
                  //         color: AppColors.textSecondary),
                  //   ),
                  // ),
                  const Divider(
                    color: AppColors.buttonPrimary,
                    thickness: 0.8,
                  ),

                  // Privacy Policy
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                    title: Text(
                      'Phone Number',
                      style: GoogleFonts.lexend(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Text(
                      user.user?.phoneNumber.toString() ?? "",
                      style: GoogleFonts.lexend(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary),
                    ),
                  ),

                  40.verticalSpace,
                  CustomButtom(
                    width: 1.sw,
                    callback: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditProfileView(),
                          ));
                    },
                    buttonText: "Edit Profile",
                  ),
                  15.verticalSpace,
                  CustomOutlineButtom(
                    width: 1.sw,
                    callback: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const CreateAndEditSecurityQuestionsView(
                              fromProfileView: true,
                            ),
                          ));
                    },
                    buttonText: "Edit Security Questions",
                  ),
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
