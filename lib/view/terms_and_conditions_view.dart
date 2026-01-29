import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditionsView extends StatefulWidget {
  const TermsAndConditionsView({super.key});

  @override
  State<TermsAndConditionsView> createState() => _TermsAndConditionsViewState();
}

class _TermsAndConditionsViewState extends State<TermsAndConditionsView> {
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
                        "Terms & Conditions",
                        style: AppFonts.heading1,
                      ),
                    ),
                  ],
                ),
                30.verticalSpace,
                _buildSection(
                  '1. Introduction',
                  'EZ Medrex is designed to offer a safe and user-friendly way to store, organize, and manage your medical record credentials, including healthcare portal URLs, usernames, and passwords. These Terms & Conditions govern your use of our platform. By signing up and using EZ Medrex, you agree to comply with these terms. If you do not agree with any part of these terms, you should not use the service.',
                ),
                _buildSection(
                  '2. Who Can Use EZ Medrex?',
                  'To use EZ Medrex, you must be at least 18 years old. If you are under 18, you may only use the service with the consent and supervision of a parent or legal guardian. By creating an account, you confirm that you meet this eligibility requirement.',
                ),
                _buildSection(
                  '3. Your Account & Responsibilities',
                  'When you create an account, you are responsible for keeping your login credentials confidential. You must not share your password with anyone or allow unauthorized access to your account. If you suspect any unauthorized use of your account or notice suspicious activity, you should notify us immediately at [Support Email]. You are also responsible for ensuring that the information you provide during registration and throughout your use of the platform is accurate and up to date. EZ Medrex is not responsible for any issues that arise due to incorrect or outdated information provided by you.',
                ),
                _buildSection(
                  '4. Using EZ Medrex',
                  'EZ Medrex is intended for personal use to securely store and manage medical record credentials. You may use the platform to save, retrieve, and organize your login details for healthcare portals. However, you must not use EZ Medrex for any illegal, fraudulent, or unauthorized purposes. You may not attempt to hack, copy, modify, or distribute any part of our service. You also may not use another person’s account without explicit permission. Any violation of these terms may result in the suspension or termination of your account.',
                ),
                _buildSection(
                  '5. Privacy & Security',
                  'We take your privacy and data security seriously. We use encryption and other security measures to protect your stored credentials. Your data is never shared with third parties without your consent. To learn more about how we handle your personal information, please review our Privacy Policy below.',
                ),
                _buildSection(
                  '6. Service Availability',
                  'While we strive to keep EZ Medrex running smoothly, we do not guarantee that the service will always be available without interruptions. Occasionally, we may need to perform system maintenance, introduce new features, or enhance security measures, which could result in temporary service disruptions. We are not responsible for downtime or service interruptions caused by internet failures, technical issues, or circumstances beyond our control.',
                ),
                _buildSection(
                  '7. Account Termination',
                  'We hope you find EZ Medrex useful, but we reserve the right to suspend or delete accounts if a user violates these Terms & Conditions, engages in unauthorized or fraudulent activities, or if we receive legal orders requiring account deactivation. If you wish to delete your account, you can do so from the settings menu in the app or by contacting us at [Support Email]. INSERT EMAIL HERE',
                ),
                _buildSection(
                  '8. Third-Party Links',
                  'EZ Medrex may include links to external healthcare portals for your convenience. However, we are not responsible for the security, content, or privacy practices of these third-party websites. When accessing external sites, you do so at your own risk and should review their respective privacy policies and terms.',
                ),
                _buildSection(
                  '9. Changes to These Terms',
                  'As our service evolves, we may update these Terms & Conditions. If significant changes are made, we will notify you via email or through an in-app notification. Continuing to use the platform after updates signifies your acceptance of the new terms.',
                ),
                _buildSection(
                  '10. Contact Us',
                  'If you have any questions or concerns regarding these terms, feel free to reach out to us at [Support Email]. INSERT EMAIL HERE',
                ),
                50.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lexend(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
          5.verticalSpace,
          Text(
            content,
            style: GoogleFonts.lexend(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.otpBorderColor,
            ),
          ),
        ],
      ),
    );
  }
}
