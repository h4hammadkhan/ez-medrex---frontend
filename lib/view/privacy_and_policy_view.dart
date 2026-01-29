import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyAndPolicyView extends StatefulWidget {
  const PrivacyAndPolicyView({super.key});

  @override
  State<PrivacyAndPolicyView> createState() => _PrivacyAndPolicyViewState();
}

class _PrivacyAndPolicyViewState extends State<PrivacyAndPolicyView> {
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
                        "Privacy & Policy",
                        style: AppFonts.heading1,
                      ),
                    ),
                  ],
                ),
                30.verticalSpace,
                _buildTitleAndContent(
                  '1. Introduction',
                  'Your privacy is of utmost importance to us. This Privacy Policy explains how EZ Medrex collects, uses, and protects your information. By using EZ Medrex, you consent to the practices outlined in this policy. Our goal is to ensure transparency in how we handle your personal data and to provide you with full control over your information.',
                ),
                _buildTitleAndContent(
                  '2. What Information We Collect',
                  'To provide a seamless and secure experience, we collect certain types of information. When you create an account, we ask for details such as your email address, name, date of birth, and answers to security questions. When you store credentials, we collect and encrypt the healthcare portal URLs, usernames, and passwords that you choose to save. Additionally, we automatically collect certain non-personal data, such as device type and usage patterns, to improve the performance of the platform. However, we do not collect or store your actual medical records—only the login details you manually enter.',
                ),
                _buildTitleAndContent(
                  '3. How We Use Your Information',
                  'The primary purpose of collecting your information is to provide a secure and efficient credential management service. We use your information to store and retrieve your medical login credentials, enhance user experience, improve app performance, and assist with customer support. Occasionally, we may send important security updates or notifications related to your account. We do not sell, rent, or share your personal data with advertisers or unauthorized third parties.',
                ),
                _buildTitleAndContent(
                  '4. Cookies & Tracking Technologies',
                  'EZ Medrex uses cookies and similar tracking technologies to improve your experience and optimize the functionality of our platform. Cookies are small data files stored on your device that help us remember your preferences, analyze usage patterns, and enhance security.',
                ),
                5.verticalSpace,
                Text(
                  'We use cookies to:',
                  style: GoogleFonts.lexend(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.otpBorderColor,
                  ),
                ),
                5.verticalSpace,
                _bulletPoint(
                  'Maintain secure sessions so that you don’t have to log in repeatedly.',
                ),
                _bulletPoint(
                  'Recognize returning users and provide a personalized experience.',
                ),
                _bulletPoint(
                  'Monitor platform performance to improve functionality and detect potential issues.',
                ),
                _bulletPoint(
                  'Analyze usage trends to enhance our services and user interface.',
                ),
                5.verticalSpace,
                _buildSection(
                  'You have full control over your cookie preferences. You can manage, disable, or delete cookies from your device settings. However, disabling cookies may affect certain functionalities, such as automatic login or personalized features. EZ Medrex does not use cookies for advertising or tracking your browsing activities outside our platform.',
                ),
                _buildTitleAndContent(
                  '5. Data Security',
                  'Protecting your data is our top priority. We use industry-standard encryption to safeguard your stored credentials. Your passwords are never visible to us and can only be accessed by you. We regularly update our security measures to protect against unauthorized access, data breaches, and potential threats.',
                ),
                _buildTitleAndContent(
                  '6. Data Sharing & Third Parties',
                  'We do not share your personal data with third parties, except in limited situations necessary to provide the service. This includes sharing data with trusted service providers, such as cloud storage partners, who help us maintain EZ Medrex securely. In rare cases, we may be required to disclose your data if compelled by law or legal authorities.',
                ),
                _buildTitleAndContent(
                  '7. Your Rights & Control Over Your Data',
                  'You have full control over your data. You can access and update your personal information within the app, request to delete your account, and manage your notification preferences. If you choose to delete your account, all associated credentials will be permanently erased from our system within 30 days.',
                ),
                _buildTitleAndContent(
                  '8. Data Retention',
                  'We retain your information only as long as your account remains active. If you delete your account, all stored credentials and personal data will be permanently removed. However, certain minimal data may be retained for legal or compliance purposes if required.',
                ),
                _buildTitleAndContent(
                  '9. Changes to This Privacy Policy',
                  'As technology and regulations evolve, we may update this Privacy Policy to reflect new security practices or legal requirements. If we make major changes, we will notify you through email or in-app alerts. By continuing to use EZ Medrex, you acknowledge and agree to any updated policies.',
                ),
                _buildTitleAndContent(
                  '10. Contact Us',
                  'If you have any questions about this Privacy Policy, cookies, or how your data is handled, please reach out to us at [Support Email]. INSERT EMAIL HERE. We are committed to protecting your privacy and ensuring that you feel secure using EZ Medrex.',
                ),
                50.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleAndContent(String title, String content) {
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
          const SizedBox(height: 4),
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

  Widget _buildSection(String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        content,
        style: GoogleFonts.lexend(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          color: AppColors.otpBorderColor,
        ),
      ),
    );
  }

  Widget _bulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontSize: 24.sp)),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.lexend(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.otpBorderColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
