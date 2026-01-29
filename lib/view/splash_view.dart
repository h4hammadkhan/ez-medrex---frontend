import 'package:ez_medrex/viewModels/services/splash_service.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    SplashService().initializeApp(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.primaryLight,
        bottomNavigationBar: SizedBox(
          height: 70.h,
          child: Column(
            children: [
              SvgPicture.asset(
                "assets/images/splash_bottom_image.svg",
              ),
            ],
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Center(child: Image.asset("assets/images/logo.png"))],
        ));
  }
}
