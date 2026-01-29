import 'dart:io';

import 'package:ez_medrex/view/splash_view.dart';
import 'package:ez_medrex/viewModels/services/in_app_purchase/in_app_subscription_service.dart';
import 'package:ez_medrex/viewModels/services/notification_service/notification-service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Handling a background message: ${message.messageId}');
  await Firebase.initializeApp();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensure proper initialization
  HttpOverrides.global = MyHttpOverrides();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  InAppSubscriptionService.init();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  FireBaseNotificationServices notificationServices =
      FireBaseNotificationServices();

  @override
  void initState() {
    super.initState();
    notificationServices.requestNotificationPermission();
    notificationServices.firebaseInit(context);
    notificationServices.getDeviceToken();
    notificationServices.forgroundMessage();
    notificationServices.setupInteractMessage(context);
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        useInheritedMediaQuery: true,
        designSize: const Size(430, 932),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler:
                  const TextScaler.linear(1.0), // Set a fixed text scale factor
            ),
            child: GetMaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'EZ MEDREX',
              initialRoute: '/',
              routes: {
                // '/': (context) => const LoginView(),
                '/': (context) => const SplashView(),
                // '/onboarding': (context) => OnboardingView(),
                // '/login': (context) => const LoginView(),
                // '/forgetPassword': (context) => const ForgetPasswordView(),
                // '/createProfile': (context) => const CreateProfileView(),
                // AppRoutes.signupview: (context) => const SignUpView(),
                // AppRoutes.otpview: (context) => const OtpView(),
                // AppRoutes.createsecurityquestionsview: (context) =>
                //     const CreateSecurityQuestionsView(),
                // AppRoutes.changepasswordview: (context) =>
                //     const ChangePasswordView(),
                // AppRoutes.homeview: (context) => const HomeView(),
                // AppRoutes.settingview: (context) => const SettingView(),
              },
            ),
          );
        });
  }
}
