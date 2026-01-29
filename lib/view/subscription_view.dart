import 'package:ez_medrex/model/subscription/subscription_model.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/viewModels/controller/subscription_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SubscriptionView extends StatefulWidget {
  const SubscriptionView({super.key});

  @override
  State<SubscriptionView> createState() => _SubscriptionViewState();
}

class _SubscriptionViewState extends State<SubscriptionView> {
  final SubscriptionController subsController =






















  
      Get.put(SubscriptionController());

  @override
  void initState() {
    subsController.fetchPackages();
    subsController.getMySubscription();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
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
                    70.horizontalSpace,
                    Expanded(
                      child: Text("Subscription", style: AppFonts.heading1),
                    ),
                  ],
                ),
                40.verticalSpace,
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/images/idea.svg",
                      fit: BoxFit.scaleDown,
                    ),
                    5.horizontalSpace,
                    Text(
                      "EZ Medrex Premium Access",
                      style: AppFonts.mediumBlack,
                    ),
                  ],
                ),
                20.verticalSpace,
                Text(
                  "Unlock the full potential of EZ Medrex store unlimited credentials, get priority support, and enjoy a seamless experience with our premium plan.",
                  style: AppFonts.caption2,
                ),
                20.verticalSpace,
                Obx(() {
                  return subsController.fetchPackagesLoader.value
                      ? Center(
                          child: Utils.spinkitFadingCircle,
                        )
                      : subsController.fetchPackagesError.value.isNotEmpty
                          ? Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  subsController.fetchPackagesError.value
                                      .toString(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            )
                          : SubscriptionCard(
                              packages: subsController.packages,
                              subsController: subsController,
                            );
                }),
                10.verticalSpace,
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 12.sp, color: Colors.black),
            children: [
              const TextSpan(
                text: "Note:\n",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text:
                    "Subscriptions are tied to your ${isIOS ? "Apple ID" : "Google Account"}. If you delete your account, cancel the subscription first via ",
              ),
              TextSpan(
                text: isIOS ? "reportaproblem.apple.com" : "play.google.com",
                style: const TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                  fontStyle: FontStyle.italic,
                ),
                // Optional: Add gesture recognizer to make it clickable
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    launchUrl(Uri.parse(isIOS
                        ? "https://reportaproblem.apple.com"
                        : "https://play.google.com/store/account/subscriptions"));
                  },
              ),
              const TextSpan(text: "."),
            ],
          ),
        ),
      ),
    );
  }
}

class SubscriptionCard extends StatelessWidget {
  final List<SubscriptionModel> packages;
  final SubscriptionController subsController;
  const SubscriptionCard({
    super.key,
    required this.packages,
    required this.subsController,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        itemCount: packages.length,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.buttonPrimary),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text("Only \$5/month ", style: AppFonts.mediumBlack),
                Text("Only ${packages[index].priceInString}/month",
                    style: AppFonts.mediumBlack),
                Text(packages[index].title.split("(EzMedRex)")[0],
                    style: AppFonts.caption2),
                packages[index].dateOfExpiration != null
                    ? Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                "Expires on ",
                                style: AppFonts.caption2,
                              ),
                              Text(
                                Utils.formateMMDYYYYjm(packages[index]
                                    .dateOfExpiration!
                                    .toLocal()),
                                style: AppFonts.caption2,
                              ),
                            ],
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
                10.verticalSpace,
                Text(
                  "Simplify medical record credentials management like never before.",
                  style: AppFonts.caption2,
                ),
                10.verticalSpace,
                GetBuilder<SubscriptionController>(builder: (controller) {
                  return CustomButtom(
                    isDisable: packages[index].isPurchased,
                    width: 1.sw,
                    loader: false,
                    callback: () {
                      subsController.purchasePackage(context, index);
                    },
                    buttonText: packages[index].isPurchased
                        ? "Subscribed"
                        : "Purchase Now",
                  );
                })
              ],
            ),
          );
        });
  }
}
