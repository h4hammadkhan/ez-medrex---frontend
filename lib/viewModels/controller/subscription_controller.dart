import 'dart:developer';
import 'dart:ffi';

import 'package:ez_medrex/model/subscription/subscription_model.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:ez_medrex/viewModels/services/in_app_purchase/in_app_subscription_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionController extends GetxController {
  final InAppSubscriptionService inAppSubscriptionApi =
      InAppSubscriptionService();
  RxList<SubscriptionModel> packages = RxList<SubscriptionModel>();

  RxBool fetchPackagesLoader = true.obs;
  RxString fetchPackagesError = "".obs;
  final UserController userController = Get.put(UserController());
  final UserPreferences userPreferences = Get.put(UserPreferences());
  final BottomBarController bottomBarController =
      Get.put(BottomBarController());

  @override
  void onInit() {
    super.onInit();
    revenueCatlogin();
  }

  @override
  void onClose() {
    removeRevenueCatListeners();
    super.onClose();
  }

  void setPackages(List<SubscriptionModel> fundData) {
    packages.clear();
    packages.addAll(fundData.reversed);
  }

  void fetchPackages() {
    fetchPackagesLoader.value = true;
    fetchPackagesError.value = "";

    inAppSubscriptionApi.fetchOffers().then((Map data) {
      fetchPackagesLoader.value = false;

      if (data["status"]) {
        setPackages(data["packages"]);
        fetchPackagesError.value = "";
      } else {
        fetchPackagesError.value =
            "Subscriptions are under review or coming soon. Please check back later.";
      }
      update();
    }).onError((error, stackTrace) {
      fetchPackagesLoader.value = false;
      fetchPackagesError.value =
          "Subscriptions are under review or coming soon. Please check back later.";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
      update();
    });
  }

  void purchasePackage(BuildContext context, int index) {
    Utils.spinKitFadingCircle(context: context);
    inAppSubscriptionApi.purchasePackage(packages[index].package).then(
      (value) {
        if (value["status"]) {
          log(value["package"].toString());
          // userController.setUserExpireSubscriptionValue(true);
          Get.close(1);
          userPreferences.removeStoredCreds().then((value) {});
          getMySubscription().then((value) {
            if (context.mounted) {
              showSuccessPopup(
                context: context,
                buttonTitle: "Continue",
                heading: "Successfully",
                title: 'You Have Successfully Purchased Subscription',
                dismissible: false,
                onTap: () {
                  getMySubscription();
                  Get.close(1);
                },
              );
            }
          });
        } else {
          Get.close(1);
        }
      },
    );
  }

  Future<void> revenueCatlogin() async {
    String userId = userController.user.value.user?.sId.toString() ?? "";
    inAppSubscriptionApi.login(userId).then((logInResult) {
      log(logInResult.customerInfo.toString(), name: "LOG");
      revenueCatCustomerListener();
    }).onError((error, stactTrace) {
      debugPrint('Login failed: $error');
    });
  }

  Future<void> revenueCatLogout() async {
    try {
      final result = await inAppSubscriptionApi.logout();
      log(result.toString(), name: "LOG");
    } catch (error) {
      debugPrint('Logout failed: $error');
    }
  }

/*************  ✨ Windsurf Command ⭐  *************/
  /// Listens to changes in the user's subscription status. When the user's subscription status changes,
/*******  14b53549-3084-4eff-9e97-917e7de1d411  *******/ void
      revenueCatCustomerListener() {
    /// if the user is subscribed and update the [SubscriptionController] accordingly.
    log("hit", name: "customerInfo");
    Purchases.addCustomerInfoUpdateListener((customerInfo) {
      log(customerInfo.toString(), name: "customerInfo");

      // Re-check subscription status when data changes
      if (customerInfo.activeSubscriptions.isNotEmpty) {
        // User is subscribed
        debugPrint('Active subscription: ${customerInfo.activeSubscriptions}');
      } else {
        // Subscription has ended or trial expired
        debugPrint('No active subscriptions');
      }
      // Update the notifier with the new customerInfo
    });
  }

  void removeRevenueCatListeners() {
    Purchases.removeCustomerInfoUpdateListener((customerInfo) {
      log(customerInfo.toString(), name: "removeRevenueCatListeners");
    });
  }

  Future<bool> checkSubscriptionStatus() async {
    SubscriptionStatus result =
        await inAppSubscriptionApi.checkSubscriptionStatus();
    if (result.status) {
      log(result.customerInfo.toString(), name: "checkSubscriptionStatus");
      return true;
    } else {
      log(result.customerInfo.toString(), name: "checkSubscriptionStatus");
      return false;
    }
  }

  Future<void> getMySubscription() async {
    SubscriptionStatus result =
        await inAppSubscriptionApi.checkSubscriptionStatus();
    if (result.status) {
      for (var value in result.customerInfo!.activeSubscriptions) {
        packages.asMap().entries.forEach((entry) {
          int index = entry.key; // Index of the package
          var pkg = entry.value; // Package item

          if (pkg.identifier == value) {
            packages[index].isPurchased = true;
            packages[index].dateOfExpiration = DateTime.tryParse(
                result.customerInfo?.latestExpirationDate ?? "");
            packages[index].dateOfPurchase =
                DateTime.tryParse(result.customerInfo?.requestDate ?? "");

            update();
          }
        });
      }
    } else {
      debugPrint(result.error.toString());
    }
  }
}
