import 'dart:io';

import 'package:ez_medrex/model/subscription/subscription_model.dart';
import 'package:flutter/foundation.dart';

// ignore: depend_on_referenced_packages
import 'package:purchases_flutter/purchases_flutter.dart';

class InAppSubscriptionService {
  static const googleApiKey = "goog_xVUbENJpxxPSydwEqzdqWHlObeq";
  static const appleApiKey = "appl_wEuRGwFAGtOOWloCxcKIlGmvAep";

  static Future init() async {
    await Purchases.setLogLevel(LogLevel.debug);
    if (Platform.isIOS) {
      final configuration = PurchasesConfiguration(appleApiKey);
      await Purchases.configure(configuration);
    } else {
      final configuration = PurchasesConfiguration(googleApiKey);
      await Purchases.configure(configuration);
    }
  }

  Future<LogInResult> login(String userId) async {
    try {
      final logInResult = await Purchases.logIn(userId);
      return logInResult; // Successfully return the value
    } catch (error) {
      debugPrint('Login failed: $error');
      throw Exception('Login failed: $error'); // Throw an exception on error
    }
  }

  Future<CustomerInfo> logout() async {
    try {
      final CustomerInfo data = await Purchases.logOut();
      return data; // Successfully return the value
    } catch (error) {
      debugPrint('Logout failed: $error');
      throw Exception('Logout failed: $error'); // Throw an exception on error
    }
  }

  Future<Map> fetchOffers() async {
    try {
      final offerings = await Purchases.getOfferings();
      final packageDataList = offerings.all.values.map((e) => e).toList();

      // log(packageDataList[0].toString());
      List<SubscriptionModel> subscriptionPackages = List.from(packageDataList[0]
          .availablePackages
          .map(
            (e) => SubscriptionModel(
              identifier: e.storeProduct.identifier.toString(),
              description: e.storeProduct.description,
              package: e,
              subscriptionPeriod: e.storeProduct.subscriptionPeriod.toString(),
              paymentType: Platform.isIOS ? "applepay" : "googlepay",
              currencyCode: e.storeProduct.currencyCode,
              priceInString: e.storeProduct.priceString,
              price: e.storeProduct.price,
              title: e.storeProduct.title,
              isPurchased: false, // for check mark at subscription card
            ),
          )
          .toList());

      return {"packages": subscriptionPackages, "status": true};
    } catch (error) {
      debugPrint(error.toString());
      return {"packages": [], "status": false, "error": error};
    }
  }

  Future<Map> purchasePackage(dynamic package) async {
    try {
      CustomerInfo customerInfo = await Purchases.purchasePackage(package);
      return {"status": true, "customerInfo": customerInfo, "package": package, "message": "Success"};
    } catch (error) {
      debugPrint("EXP:$error");
      return {"status": false, "message": error.toString()};
    }
  }

  Future<SubscriptionStatus> checkSubscriptionStatus() async {
    try {
      CustomerInfo customerInfo = await Purchases.getCustomerInfo();

      if (customerInfo.activeSubscriptions.isNotEmpty) {
        // User is subscribed
        // debugPrint('Active subscription: ${customerInfo.activeSubscriptions}');
        return SubscriptionStatus(
          customerInfo: customerInfo,
          status: true,
        );
      } else {
        // Subscription has ended or trial expired
        debugPrint('No active subscriptions');
        return SubscriptionStatus(
          customerInfo: customerInfo,
          status: false,
        );
      }
    } catch (error) {
      return SubscriptionStatus(status: false, customerInfo: null, error: error);
    }
  }
}

class SubscriptionStatus {
  CustomerInfo? customerInfo;
  bool status;
  Object? error;
  SubscriptionStatus({required this.customerInfo, required this.status, this.error});
}
