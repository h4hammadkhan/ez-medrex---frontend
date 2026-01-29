import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppInput extends StatelessWidget {
  const AppInput({
    required this.placeHolder,
    this.error = '',
    this.label = '',
    this.keyboardType,
    this.controller,
    this.showPasswordIcon = false,
    this.onTap,
    this.obscureText = false,
    this.readOnly = false,
    this.isAutoValidate = false,
    this.validator,
    this.enabled,
    this.horizontalMargin = 20,
    this.bottomMargin = 20,
    this.verticalPadding = 20,
    this.maxLines = 1,
    this.maxLenght = 100,
    this.prefixIcon,
    this.postfixIcon,
    this.onChanged,
    this.onEnventSumbit,
    this.textarea = true,
    this.backColor,
    this.inputWidth,
    this.isCounterText = false,
    this.isAutoFocus = false,
    this.contentPadding,
    this.borderColor = AppColors.textSecondary,
    super.key,
  });

  final String placeHolder;
  final EdgeInsetsGeometry? contentPadding;
  final String? label;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final bool? showPasswordIcon;
  final VoidCallback? onTap;
  final bool? obscureText;
  final bool readOnly;
  final bool isAutoValidate;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onEnventSumbit;
  final bool? enabled;
  final double? horizontalMargin;
  final double? bottomMargin;
  final double? verticalPadding;
  final double? inputWidth;
  final int? maxLines;
  final int? maxLenght;
  final Widget? prefixIcon;
  final Widget? postfixIcon;
  final String error;
  final bool textarea;
  final Color? backColor;
  final bool isCounterText;
  final bool isAutoFocus;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final customInputDecoration = InputDecoration(
      errorMaxLines: 2,
      prefixIcon: prefixIcon,
      counterText: isCounterText ? null : '',
      filled: false,
      fillColor: Colors.transparent,
      hintText: placeHolder,
      iconColor: const Color(0xFFD4DDE5),
      contentPadding: contentPadding ??
          EdgeInsets.symmetric(horizontal: 20, vertical: verticalPadding!),
      border: const OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.buttonPrimary),
        borderRadius: BorderRadius.circular(
          12.r,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: borderColor!,
        ),
        borderRadius: BorderRadius.circular(
          12.r,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
        borderRadius: BorderRadius.circular(
          8.r,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
        borderRadius: BorderRadius.circular(
          8.r,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.grey,
        ),
        borderRadius: BorderRadius.circular(
          8.r,
        ),
      ),
      hintStyle:
          GoogleFonts.lexend(fontSize: 15.sp, fontWeight: FontWeight.w300),
      suffixIcon: showPasswordIcon!
          ? InkWell(
              onTap: onTap,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  5.sp,
                  5.sp,
                  2.sp,
                  5.sp,
                ),
                child: obscureText!
                    ? const Icon(
                        Icons.remove_red_eye_outlined,
                        color: Color(0xFFCACACA),
                      )
                    : const Icon(
                        Icons.password_rounded,
                        size: 18,
                        color: Color(0xFFCACACA),
                      ),
              ),
            )
          : postfixIcon,
      errorText: error.isEmpty ? null : error,
      errorStyle: TextStyle(
        color: Colors.red,
        fontSize: 14.sp,
      ),
      counterStyle: TextStyle(
        fontSize: 14.sp,
        color: Colors.white,
      ),
    );

    return Container(
      width: inputWidth,
      margin: EdgeInsets.fromLTRB(
        horizontalMargin!,
        0,
        horizontalMargin!,
        bottomMargin!,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label! == '')
            Container()
          else
            Container(
              margin: const EdgeInsets.only(left: 8),
              child: Text(label!, style: AppFonts.bodySmall),
            ),
          8.verticalSpace,
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: TextFormField(
              readOnly: readOnly,
              onFieldSubmitted: onEnventSumbit,
              autofocus: isAutoFocus,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16.sp,
              ),
              keyboardType: keyboardType,
              controller: controller,
              onChanged: onChanged,
              decoration: customInputDecoration,
              obscureText: obscureText!,
              validator: validator,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              enabled: enabled,
              maxLines: maxLines,
              maxLength: maxLenght,
            ),
          ),
        ],
      ),
    );
  }
}
