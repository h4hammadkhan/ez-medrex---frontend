// import 'package:shared_preferences/shared_preferences.dart';

// class OnboardingService {
//   static const String _onboardingKey = "hasSeenOnboarding";

//   /// Check if onboarding has been completed
//   static Future<bool> hasSeenOnboarding() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getBool(_onboardingKey) ?? false;
//   }

//   /// Mark onboarding as completed
//   static Future<void> completeOnboarding() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool(_onboardingKey, true);
//   }
// }
