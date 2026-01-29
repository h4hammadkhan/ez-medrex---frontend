import 'package:ez_medrex/res/assets/assets_icons.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/view/Ticket_view.dart';
import 'package:ez_medrex/viewModels/controller/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HelpAndFeedbackView extends StatefulWidget {
  const HelpAndFeedbackView({super.key});

  @override
  State<HelpAndFeedbackView> createState() => _HelpAndFeedbackViewState();
}

class _HelpAndFeedbackViewState extends State<HelpAndFeedbackView> {
  final SettingController settingController = Get.find<SettingController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    Center(
                      child: Text(
                        "Help & Feedback",
                        style: AppFonts.heading1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                30.verticalSpace,
                Text(
                  "Instructions",
                  style: GoogleFonts.lexend(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                10.verticalSpace,
                Text(
                  "At EZ Medrex, we value your experience and are here to assist you every step of the way. If you have any questions, need technical support, or want to report an issue, we’re always ready to help.",
                  style: GoogleFonts.lexend(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.otpBorderColor,
                  ),
                ),
                15.verticalSpace,
                Text(
                  "1. Encountering a problem? Our support team is just a message away. Simply submit a support ticket, and we’ll work on resolving your concerns as quickly as possible.",
                  style: GoogleFonts.lexend(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.otpBorderColor,
                  ),
                ),
                15.verticalSpace,
                Text(
                  "2. We also appreciate your feedback! Your insights help us improve and enhance EZ Medrex to better serve your needs.",
                  style: GoogleFonts.lexend(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.otpBorderColor,
                  ),
                ),
                15.verticalSpace,
                Text(
                  "3. Have suggestions for new features? Let us know! We’re constantly striving to make your experience seamless and more secure.",
                  style: GoogleFonts.lexend(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.otpBorderColor,
                  ),
                ),
                15.verticalSpace,
                Text(
                  "For assistance or to share your thoughts, reach out through the app. We’re committed to making EZ Medrex the best it can be for you!",
                  style: GoogleFonts.lexend(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.otpBorderColor,
                  ),
                ),
                20.verticalSpace,
                Text(
                  "Social Links",
                  style: GoogleFonts.lexend(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                10.verticalSpace,
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        settingController
                            .openSocialLink("https://www.instagram.com/");
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.buttonPrimary,
                            width: 1.5,
                          ),
                        ),
                        child: SvgPicture.asset(
                          AssetsIcons.instaSvg,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                    10.horizontalSpace,
                    GestureDetector(
                      onTap: () {
                        settingController
                            .openSocialLink("https://www.facebook.com/");
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.buttonPrimary,
                            width: 1.5,
                          ),
                        ),
                        child: SvgPicture.asset(
                          AssetsIcons.facebookSvg,
                          fit: BoxFit.scaleDown,
                          colorFilter: const ColorFilter.mode(
                            AppColors.black,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                20.verticalSpace,
                CustomButtom(
                  callback: () {
                    Get.to(() => const TicketView());
                  },
                  buttonText: "Submit Ticket",
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
