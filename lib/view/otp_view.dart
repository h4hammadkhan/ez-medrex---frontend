import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/viewModels/controller/otp_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class OtpView extends StatefulWidget {
  final bool fromForgetPassword;
  final String userEmail;
  const OtpView(
      {super.key, required this.userEmail, this.fromForgetPassword = false});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final otpController = Get.put(OtpController());
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          toolbarHeight: 40.h,
          leading: GestureDetector(
            onTap: () {
              Get.close(1);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: 20.h,
                width: 40.h,
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.buttonPrimary),
                    borderRadius: BorderRadius.circular(100)),
                child: SvgPicture.asset(
                  "assets/images/Union.svg",
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/logo.png",
                    scale: 1.5,
                  ),
                ],
              ),
              30.verticalSpace,
              Container(
                width: 1.sw,
                height: 1.sh,
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(blurRadius: 2, color: AppColors.buttonPrimary),
                  ],
                  color: Color(0xffEFFCFB),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    10.verticalSpace,
                    Center(child: Text("OTP", style: AppFonts.heading1)),
                    10.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40.w),
                      child: Center(
                        child: Text(
                            textAlign: TextAlign.center,
                            "We have sent you an email containing 6 digit of verification code. Please enter the code to verify your identity",
                            style: AppFonts.bodySmall),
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
                            Obx(() {
                              return Pinput(
                                enabled: otpController.otpEnabled.value,
                                controller: otpController.pinController.value,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "* Required";
                                  } else if (value.length < 6) {
                                    return "Please fill all the OTP";
                                  } else {
                                    return null;
                                  }
                                },
                                length: 6,
                                disabledPinTheme: PinTheme(
                                  width: 60,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: const Color.fromRGBO(
                                          196, 196, 196, 1),
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                defaultPinTheme: PinTheme(
                                  width: 60,
                                  height: 50,
                                  textStyle: const TextStyle(
                                      fontSize: 20,
                                      color: Color.fromRGBO(30, 60, 87, 1),
                                      fontWeight: FontWeight.w600),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors.otpBorderColor),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                focusedPinTheme: PinTheme(
                                  width: 60,
                                  height: 50,
                                  textStyle: const TextStyle(
                                      fontSize: 20,
                                      color: Color.fromRGBO(30, 60, 87, 1),
                                      fontWeight: FontWeight.w600),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors.buttonPrimary),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                errorTextStyle: TextStyle(
                                    fontSize: 16.sp, color: AppColors.error),
                                errorPinTheme: PinTheme(
                                  width: 60,
                                  height: 50,
                                  textStyle: const TextStyle(
                                      fontSize: 20,
                                      color: Color.fromRGBO(30, 60, 87, 1),
                                      fontWeight: FontWeight.w600),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.error),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                closeKeyboardWhenCompleted: true,
                                cursor: const Text("-"),
                                keyboardType: TextInputType.number,
                                toolbarEnabled: true,
                                onClipboardFound: (value) {
                                  debugPrint(value);
                                },
                              );
                            }),
                            30.verticalSpace,
                            Center(
                              child: Obx(() {
                                return CustomButtom(
                                  loader: otpController.loading.value,
                                  width: 1.sw,
                                  callback: () {
                                    if (_formKey.currentState!.validate()) {
                                      if (widget.fromForgetPassword) {
                                        otpController.verifyOPT("forgot");
                                        // Get.to(() => const ChangePasswordView());
                                      } else {
                                        otpController.verifyOPT("signup");
                                      }
                                    }
                                  },
                                  buttonText: "Verify",
                                );
                              }),
                            ),
                            ShaderMask(
                              shaderCallback: (Rect bounds) {
                                return const LinearGradient(
                                        colors: [
                                      Color(0xFF00FFA6),
                                      Color(0xFF01DE92),
                                      Color(0xFF00BDAC),
                                    ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        tileMode: TileMode.repeated)
                                    .createShader(bounds);
                              },
                              blendMode: BlendMode.srcIn,
                              child: Center(
                                child: CircularCountDownTimer(
                                  duration: 60,
                                  initialDuration: 0,
                                  controller: otpController.countDownController,
                                  width: MediaQuery.of(context).size.width / 3,
                                  height:
                                      MediaQuery.of(context).size.height / 3.5,
                                  fillColor: AppColors.buttonPrimary,
                                  ringColor: Colors.transparent,
                                  ringGradient: null,
                                  backgroundColor: Colors.transparent,
                                  backgroundGradient: null,
                                  strokeWidth: 10.0,
                                  strokeCap: StrokeCap.round,
                                  textStyle: TextStyle(
                                      fontSize: 25.sp,
                                      color: AppColors.black,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                  textFormat: CountdownTextFormat.MM_SS,
                                  isReverse: true,
                                  isReverseAnimation: false,
                                  isTimerTextShown: true,
                                  autoStart: true,
                                  onStart: () {
                                    otpController.isCountOver.value = true;
                                    otpController.otpEnabled.value = true;
                                    debugPrint('Countdown Started');
                                  },
                                  onComplete: () {
                                    otpController.isCountOver.value = false;
                                    otpController.otpEnabled.value = false;
                                    debugPrint('Countdown Ended');
                                  },
                                  onChange: (String timeStamp) {
                                    debugPrint('Countdown Changed $timeStamp');
                                  },
                                ),
                              ),
                            ),
                            Obx(() {
                              return Center(
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Didn't Receive Code?",
                                        style: AppFonts.lexend(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff3D3D3D),
                                        ),
                                      ),
                                      TextSpan(
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            if (!otpController
                                                .isCountOver.value) {
                                              otpController
                                                  .resendOPT(widget.userEmail);
                                            }
                                          },
                                        text: otpController.reSendLoading.value
                                            ? ' Sending...'
                                            : ' Resend Code',
                                        style: AppFonts.lexend(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                          color: otpController.isCountOver.value
                                              ? Colors.grey
                                              : const Color(0xff3D3D3D),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            })
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
