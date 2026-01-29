import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/bottom_bar_view.dart';
import 'package:ez_medrex/view/login_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/permission/permission_controller.dart';
import 'package:ez_medrex/viewModels/controller/subscription_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';

class SettingController extends GetxController {
  final _loginRepo = AuthRepository();
  UserPreferences userPreferences = UserPreferences();
  final userController = Get.put(UserController());
  final permissionController = Get.put(PermissionController());
  final subscriptionController = Get.put(SubscriptionController());
  final BottomBarController bottomBarController =
      Get.put(BottomBarController());

  final TextEditingController oldPasswordEditing = TextEditingController();
  final TextEditingController newPasswordEditing = TextEditingController();
  final TextEditingController confirmPasswordEditing = TextEditingController();

  RxBool passwordLoader = false.obs;
  RxBool deleteLoader = false.obs;
  RxBool loader = false.obs;
  final ImagePicker imagePicker = ImagePicker();
  Rx<XFile> file = XFile("").obs;

  RxBool obscureOldPassword = true.obs;
  RxBool obscurePassword = true.obs;
  RxBool obscureConfirmPassword = true.obs;

  void obscureOldPasswordToggle() {
    obscureOldPassword.value = !obscureOldPassword.value;
  }

  void obscurePasswordToggle() {
    obscurePassword.value = !obscurePassword.value;
  }

  void obscureConfirmPasswordToggle() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  Future<void> openSocialLink(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  void getImages({bool oepnCamera = false}) async {
    bool status =
        await permissionController.requestPermission(oepnCamera: oepnCamera);
    if (status) {
      final XFile? selectedImage = await imagePicker.pickImage(
        source: oepnCamera ? ImageSource.camera : ImageSource.gallery,
      );
      if (selectedImage != null) {
        file.value = XFile(selectedImage.path);
      }
    }
  }

  void deleteAccount(BuildContext context) {
    Utils.spinKitFadingCircle(context: context);

    userPreferences.getUserToken().then((token) {
      _loginRepo.deleteAccount(token).then((value) async {
        if (value["success"]) {
          userPreferences.clearAllExceptOnboardStateAndRememberMe();
          Get.delete<SubscriptionController>();
          Get.offUntil(
            GetPageRoute(
              page: () {
                return const LoginView();
              },
            ),
            (route) => route.settings.name == "/loginview",
          );
        } else {
          debugPrint(value.toString());
          Utils.snackBar('Password', value["message"].toString());
          Get.close(1);
        }
      }).onError((error, stackTrace) {
        Get.close(1);
        debugPrint(error.toString());
        Utils.snackBar("Error", error.toString());
      });
    });
  }

  void toggleNotification() {
    loader.value = true;

    userPreferences.getUserToken().then((token) {
      _loginRepo.toggleNotifiation(token).then((value) {
        if (value["success"]) {
          notificationONOFF.value = value["data"]["notificationToggle"];
        } else {
          debugPrint(value.toString());
          Utils.snackBar('Password', value["message"].toString());
        }
        loader.value = false;
      }).onError((error, stackTrace) {
        loader.value = false;
        debugPrint(error.toString());
        Utils.snackBar("Error", error.toString());
      });
    });
  }

  void changePassword(BuildContext context) {
    passwordLoader.value = true;
    Map data = {
      "oldPassword": oldPasswordEditing.text,
      "newPassword": newPasswordEditing.text,
      "confirmPassword": confirmPasswordEditing.text,
    };
    userPreferences.getUserToken().then((token) {
      _loginRepo.changePassword(data, token).then((value) async {
        if (value["success"]) {
          if (context.mounted) {
            showSuccessPopup(
              context: context,
              heading: "Updated",
              title: 'Your password has been updated',
              onTap: () {
                newPasswordEditing.clear();
                confirmPasswordEditing.clear();
                bottomBarController.onChange(0);
                Get.off(() => const BottomBarView());
              },
            );
          }
        } else {
          debugPrint(value.toString());
          Utils.snackBar('Password', value["message"].toString());
        }
        passwordLoader.value = false;
      }).onError((error, stackTrace) {
        passwordLoader.value = false;
        debugPrint(error.toString());
        Utils.snackBar("Error", error.toString());
      });
    });
  }

  void logoutApi(BuildContext context) {
    Utils.spinKitFadingCircle(context: context);
    Map data = {"deviceToken": "new2"};
    userPreferences.getUserToken().then((token) {
      _loginRepo.logoutApi(data, token).then((value) async {
        if (value["success"]) {
          await subscriptionController.revenueCatLogout();
          await userPreferences.removeStoredCreds();
          userController.clearUser();
          userPreferences.clearAllExceptOnboardStateAndRememberMe().then(
            (value) {
              // Get.offUntil(
              //   GetPageRoute(
              //     page: () {
              //       return const LoginView();
              //     },
              //   ),
              //   (route) => route.settings.name == "/loginview",
              // );
              Get.delete<SubscriptionController>();
              Get.offAll(() => const LoginView());
            },
          );
        } else {
          debugPrint(value.toString());
          Get.close(1);
          Utils.snackBar('logout', value["message"].toString());
        }
      }).onError((error, stackTrace) {
        Get.close(1);

        debugPrint(error.toString());
        Utils.snackBar("Error", error.toString());
      });
    });
  }
}
