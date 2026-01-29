// // Riverpod Provider
// import 'package:ez_medrex/controller/login_controller.dart';
// import 'package:ez_medrex/controller/onboarding_controller.dart';
// import 'package:ez_medrex/controller/otp_controller.dart';
// import 'package:ez_medrex/controller/signup_controller.dart';
// import 'package:ez_medrex/controller/splash_controller.dart';
// import 'package:ez_medrex/core/providers/navigation_service.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// final splashControllerProvider = Provider<SplashController>((ref) {
//   final navigationService = ref.read(navigationControllerProvider);

//   return SplashController(navigationService);
// });

// final onboardingControllerProvider =
//     StateNotifierProvider<OnboardingController, int>((ref) {
//   final navigationService = ref.read(navigationControllerProvider);

//   return OnboardingController(navigationService);
// });

// final loginControllerProvider =
//     StateNotifierProvider<LoginNotifier, int>((ref) {
//   final navigationService = ref.read(navigationControllerProvider);

//   return LoginNotifier(navigationService);
// });
// final signUpControllerProvider =
//     StateNotifierProvider<SignUpController, int>((ref) {
//   final navigationService = ref.read(navigationControllerProvider);

//   return SignUpController(navigationService);
// });
// final otpControllerProvider = StateNotifierProvider<OtpController, int>((ref) {
//   final navigationService = ref.read(navigationControllerProvider);

//   return OtpController(navigationService);
// });

// final navigationControllerProvider =
//     Provider<NavigationService>((ref) => NavigationService());
