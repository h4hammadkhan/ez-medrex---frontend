import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_outline_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

void showPermissionPopup({
  required BuildContext context,
  required String heading,
  required String title,
  required Function() onSubmit,
  required Function() onClose,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Container(
          width: 1.sw,
          height: 200.h,
          decoration: const BoxDecoration(
            boxShadow: [
              BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
            ],
            color: Color(0xffEFFCFB),
            borderRadius: BorderRadius.all(
              Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Center(
                child: Text(
                  heading,
                  style: GoogleFonts.lexend(
                      fontSize: 24.sp, fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.lexend(
                    fontSize: 16.sp, fontWeight: FontWeight.w400),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomOutlineButtom(
                    width: 160,
                    callback: onClose,
                    buttonText: "No",
                  ),
                  CustomButtom(
                    width: 160,
                    callback: onSubmit,
                    buttonText: "Yes",
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

void showSuccessPopup({
  required BuildContext context,
  required String heading,
  required String title,
  bool? dismissible,
  String? buttonTitle,
  required Function() onTap,
}) {
  showDialog(
    context: context,
    barrierDismissible: dismissible ?? true,
    builder: (BuildContext context) {
      return Dialog(
        // backgroundColor: Colors.red,
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 1.sw,
              // height: 200.h,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
                ],
                color: Color(0xffEFFCFB),
                borderRadius: BorderRadius.all(
                  Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  15.verticalSpace,
                  Center(
                    child: Text(
                      heading,
                      style: GoogleFonts.lexend(
                          fontSize: 24.sp, fontWeight: FontWeight.w600),
                    ),
                  ),
                  10.verticalSpace,
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lexend(
                        fontSize: 16.sp, fontWeight: FontWeight.w400),
                  ),
                  10.verticalSpace,
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: CustomButtom(
                        width: 1.sw,
                        callback: onTap,
                        buttonText: buttonTitle ?? "Back To Home",
                      ),
                    ),
                  ),
                  15.verticalSpace,
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

void showInfoPopup({
  required BuildContext context,
  required String heading,
  required String title,
  required String primaryButtonTitle,
  required String secondaryButtonTitle,
  required Function() primaryOnTap,
  required Function() secondaryOnTap,
  bool dismissible = true,
}) {
  showDialog(
    context: context,
    barrierDismissible: dismissible,
    builder: (BuildContext context) {
      return Dialog(
        // backgroundColor: Colors.red,
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 1.sw,
              // height: 200.h,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
                ],
                color: Color(0xffEFFCFB),
                borderRadius: BorderRadius.all(
                  Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  15.verticalSpace,
                  Center(
                    child: Text(
                      heading,
                      style: GoogleFonts.lexend(
                          fontSize: 24.sp, fontWeight: FontWeight.w600),
                    ),
                  ),
                  10.verticalSpace,
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lexend(
                        fontSize: 16.sp, fontWeight: FontWeight.w400),
                  ),
                  10.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomOutlineButtom(
                            // width: 1.sw,
                            callback: primaryOnTap,
                            buttonText: primaryButtonTitle,
                          ),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: CustomButtom(
                            // width: 1.sw,
                            callback: secondaryOnTap,
                            buttonText: secondaryButtonTitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  15.verticalSpace,
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

void showCopySuccessPopup({
  required BuildContext context,
  required String heading,
  required String title,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.red,
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Container(
          width: 1.sw,
          height: 130.r,
          decoration: const BoxDecoration(
            boxShadow: [
              BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
            ],
            color: Color(0xffEFFCFB),
            borderRadius: BorderRadius.all(
              Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              10.verticalSpace,
              Center(
                child: Text(
                  heading,
                  style: GoogleFonts.lexend(
                      fontSize: 24.sp, fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.lexend(
                    fontSize: 16.sp, fontWeight: FontWeight.w400),
              ),
              10.verticalSpace,
            ],
          ),
        ),
      );
    },
  );
  Future.delayed(const Duration(milliseconds: 500), () {
    if (context.mounted) {
      Navigator.pop(context);
    }
  });
}

void askSecurityQuestionPopup(
    {required BuildContext context,
    required String heading,
    required String title,
    required String question,
    required Function() onClose,
    required Function() onSubmit,
    required Function(String?) validator,
    required Key? key,
    required TextEditingController textEditingController}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 1.sw,
              // height: 300.h,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
                ],
                color: Color(0xffEFFCFB),
                borderRadius: BorderRadius.all(
                  Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  8.verticalSpace,
                  Container(
                    alignment: Alignment.centerRight,
                    width: 1.sw,
                    child: GestureDetector(
                      onTap: onClose,
                      child: Icon(
                        Icons.close_rounded,
                        size: 40.sp,
                      ),
                    ),
                  ),
                  15.verticalSpace,
                  Center(
                    child: Text(
                      heading,
                      style: GoogleFonts.lexend(
                          fontSize: 24.sp, fontWeight: FontWeight.w600),
                    ),
                  ),
                  // 5.verticalSpace,
                  // Text(
                  //   'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit.',
                  //   textAlign: TextAlign.center,
                  //   style: GoogleFonts.lexend(
                  //       fontSize: 16.sp, fontWeight: FontWeight.w400),
                  // ),
                  20.verticalSpace,
                  Form(
                    key: key,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$question?",
                          style: GoogleFonts.lexend(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        AppInput(
                          validator: (value) => validator(value),
                          controller: textEditingController,
                          placeHolder: "Enter your answer",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                        ),
                        5.verticalSpace,
                        CustomButtom(
                          width: 1.sw,
                          callback: onSubmit,
                          buttonText: "Continue",
                        ),
                        15.verticalSpace,
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
