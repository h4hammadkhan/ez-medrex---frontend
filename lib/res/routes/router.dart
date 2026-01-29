// import 'package:ez_medrex/routes/app_routes.dart';
// import 'package:ez_medrex/views/onboarding_view.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';


// // Router Provider for Navigation Management
// final routerProvider = Provider<AppRouter>((ref) {
//   return AppRouter();
// });

// class AppRouter {
//   Route<dynamic> generateRoute(RouteSettings settings) {
//     switch (settings.name) {
//       case AppRoutes.onboarding:
//         return MaterialPageRoute(builder: (_) => OnboardingView());

//       // case AppRoutes.home:
//       //   return MaterialPageRoute(builder: (_) => HomeView());

//       default:
//         return MaterialPageRoute(
//           builder: (_) => Scaffold(
//             body: Center(child: Text('No route defined for ${settings.name}')),
//           ),
//         );
//     }
//   }
// }
