import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOutlineButtom extends StatelessWidget {
  final VoidCallback callback;
  final String buttonText;
  final double? width;
  final double? height;
  const CustomOutlineButtom({
    super.key,
    required this.callback,
    required this.buttonText,
    this.width = 345,
    this.height = 55,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: callback,
      child: Container(
        width: width?.w,
        height: height?.h,
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.buttonPrimary),
            // gradient: AppColors.primaryMainGradientLeftToRight,
            borderRadius: BorderRadius.circular(10)),
        child: Center(
          child: Text(
            buttonText,
            style: AppFonts.lexend(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
          ),
        ),
      ),
    );
  }
}
