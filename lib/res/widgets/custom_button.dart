import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButtom extends StatelessWidget {
  final VoidCallback callback;
  final String buttonText;
  final double? width;
  final double? height;
  final bool loader;
  final bool isDisable;
  const CustomButtom({
    super.key,
    required this.callback,
    required this.buttonText,
    this.width = 345,
    this.height = 55,
    this.loader = false,
    this.isDisable = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:isDisable? null : loader ? null : callback,
      child: Container(
        width: width,
        height: height?.h,
        decoration: BoxDecoration(
          color: isDisable ? Colors.grey : AppColors.buttonPrimary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: loader
              ? const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                )
              : Text(
                  buttonText,
                  style: AppFonts.lexend(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xffFFFFFF)),
                ),
        ),
      ),
    );
  }
}
