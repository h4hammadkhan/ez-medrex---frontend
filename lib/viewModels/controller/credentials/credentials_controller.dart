import 'package:ez_medrex/data/repository/credentials_repository/creds_repository.dart';
import 'package:ez_medrex/model/credentials/credentials_model.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/bottom_bar_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/subscription_controller.dart';
import 'package:ez_medrex/viewModels/services/encrypt_service/encrypt_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CredsController extends GetxController {
  final CredsRepository _credsRepository = CredsRepository();
  var credsModel = CredModel().obs;
  var searchCredsModel = CredModel().obs;
  final searchController = TextEditingController();

  final titleController = TextEditingController();
  final portalUrlController = TextEditingController();
  final userNameController = TextEditingController();
  final passwordController = TextEditingController();

  RxBool obscurePassword = true.obs;
  final BottomBarController bottomBarController = Get.put(BottomBarController());
  final UserPreferences userPreferences = UserPreferences();
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());

  var isLoading = false.obs;
  var searchMode = false.obs;
  bool isSubscribed = false;
  clearCreds() {
    titleController.clear();
    portalUrlController.clear();
    userNameController.clear();
    passwordController.clear();
  }

  loadCredsData(CredsData data) {
    titleController.text = data.title ?? "";
    portalUrlController.text = data.portalUrl ?? "";
    userNameController.text = data.userName ?? "";
    passwordController.text = showDecryptedPassword(data.password ?? "");
    obscurePassword.value = true;
  }

  void obscurePasswordToggle() {
    obscurePassword.value = !obscurePassword.value;
  }

  showDecryptedPassword(String encryptedPassword) {
    String text = AESEncrypt.decrypt(encryptedPassword);

    return text;
  }

  bool isValidUrl(String? url, {bool requireHttps = false}) {
    if (url == null || url.isEmpty) return false;

    try {
      final uri = Uri.parse(url);
      final isHttpOrHttps = uri.scheme == 'http' || uri.scheme == 'https';
      final isHttps = uri.scheme == 'https';

      return requireHttps ? isHttps : isHttpOrHttps;
    } catch (e) {
      return false;
    }
  }

  String encryptPassword(String plainTextPassword) {
    String encryptedPassword = AESEncrypt.encrypt(plainTextPassword);
    return encryptedPassword;
  }

  void searchCredentials() {
    try {
      isLoading.value = true;
      searchMode.value = true;
      userPreferences.getUserToken().then((token) {
        _credsRepository.searchCredentials(token.toString(), searchController.text).then((value) {
          if (value["success"]) {
            searchCredsModel.value = CredModel.fromJson(value);
            isLoading.value = false;
          } else {
            isLoading.value = false;
            Utils.snackBar('Credentials', value["message"]);
          }
        }).onError((error, stackTrace) {
          isLoading.value = false;
          Utils.snackBar("Error", error.toString());
        });
      });
    } catch (error) {
      isLoading.value = false;
      debugPrint(error.toString());
    }
  }

  void fetchCredentials() {
    try {
      isLoading.value = true;
      userPreferences.getUserToken().then((token) {
        _credsRepository.getCredentials(token.toString()).then((value) {
          if (value["success"]) {
            //  check if user is not subscribed and data is empty
            if (!isSubscribed && value["data"].isEmpty) {
              userPreferences.getStoredCreds().then((data) {
                credsModel.value = data;
              });
            } else {
              credsModel.value = CredModel.fromJson(value);
            }
            isLoading.value = false;
          } else {
            isLoading.value = false;
            Utils.snackBar('Credentials', 'Failed to fetch credentials');
          }
        }).onError((error, stackTrace) {
          isLoading.value = false;
          Utils.snackBar("Error", error.toString());
        });
      });
    } catch (error) {
      isLoading.value = false;
      debugPrint(error.toString());
    }
  }

  void createCredentials(BuildContext context) async {
    try {
      Map data = {
        "title": titleController.text,
        "portalUrl": portalUrlController.text,
        "userName": userNameController.text,
        "password": passwordController.text,
      };
      isSubscribed = await subscriptionController.checkSubscriptionStatus();
      if (isSubscribed) {
        isLoading.value = true;
        userPreferences.getUserToken().then((token) {
          _credsRepository.creteCredentials(data, token.toString()).then((value) {
            if (value["success"]) {
              isLoading.value = false;
              if (context.mounted) {
                showSuccessPopup(
                  context: context,
                  heading: "Added",
                  title: 'Your entry has been added\nsuccessfully',
                  onTap: () {
                    clearCreds();
                    Get.close(1);
                    bottomBarController.onChange(0);
                    Get.to(() => const BottomBarView());
                  },
                );
              }
            } else {
              isLoading.value = false;
              Utils.snackBar('Credentials', value["message"]);
            }
          }).onError((error, stackTrace) {
            isLoading.value = false;
            Utils.snackBar("Error", error.toString());
          });
        });
      } else {
        bool stored = await userPreferences.storeCreds(CredsData(
            sId: "",
            password: encryptPassword(passwordController.text),
            portalUrl: portalUrlController.text,
            title: titleController.text,
            userName: userNameController.text));
        if (stored) {
          if (context.mounted) {
            showSuccessPopup(
              context: context,
              heading: "Added",
              title: 'Your entry has been added\ntemporarily',
              onTap: () {
                clearCreds();
                Get.close(1);
                bottomBarController.onChange(0);
                Get.to(() => const BottomBarView());
              },
            );
          }
        } else {
          if (context.mounted) {
            showSuccessPopup(
              context: context,
              heading: "Alert",
              title: "Please subscribe to unlock this\nfeature",
              onTap: () {
                clearCreds();
                Get.close(1);
                bottomBarController.onChange(0);
              },
            );
          }
        }
      }
    } catch (error) {
      isLoading.value = false;
      debugPrint(error.toString());
    }
  }

  void updateCredential(String credId, BuildContext context) async {
    try {
      if (credId.isEmpty) {
        bool status = await userPreferences.updateStoredCreds(
          CredsData(
            sId: "",
            password: encryptPassword(passwordController.text),
            portalUrl: portalUrlController.text,
            title: titleController.text,
            userName: userNameController.text,
          ),
        );
        if (status) {
          if (context.mounted) {
            showSuccessPopup(
              context: context,
              heading: "Updated",
              title: "Your temporary entry has been updated\nsuccessfully",
              onTap: () {
                bottomBarController.onChange(0);
                Get.to(() => const BottomBarView());
              },
            );
          }
        }
      } else {
        isLoading.value = true;
        Map data = {
          "title": titleController.text,
          "portalUrl": portalUrlController.text,
          "userName": userNameController.text,
          "password": passwordController.text,
        };
        userPreferences.getUserToken().then((token) {
          _credsRepository.updateCredentials(credId, data, token.toString()).then((value) {
            if (value["success"]) {
              isLoading.value = false;
              if (context.mounted) {
                showSuccessPopup(
                  context: context,
                  heading: "Updated",
                  title: "Your entry has been updated\nsuccessfully",
                  onTap: () {
                    bottomBarController.onChange(0);
                    Get.to(() => const BottomBarView());
                  },
                );
              }
            } else {
              isLoading.value = false;
              Utils.snackBar('Credentials', 'Failed to update credentials');
            }
          }).onError((error, stackTrace) {
            isLoading.value = false;
            Utils.snackBar("Error", error.toString());
          });
        });
      }
    } catch (error) {
      isLoading.value = false;
      debugPrint(error.toString());
    }
  }

  void deleteCredential(String credId, BuildContext context) {
    try {
      if (credId.isEmpty) {
        userPreferences.removeStoredCreds().then((value) {
          Get.close(1);
          credsModel.value = CredModel(data: []);
          if (context.mounted) {
            showSuccessPopup(
              context: context,
              heading: "Deleted",
              title: 'Your temporary entry has been deleted\nsuccessfully',
              onTap: () {
                Get.close(1);
              },
            );
          }
        });
      } else {
        Utils.spinKitFadingCircle(context: context);
        userPreferences.getUserToken().then((token) {
          _credsRepository.deleteCredentials(credId, token.toString()).then((value) {
            if (value["success"]) {
              // credsModel = CredModel();
              credsModel.value = CredModel(data: credsModel.value.data?.where((element) => element.sId != credId).toList());
              Get.close(1);
              if (context.mounted) {
                showSuccessPopup(
                  context: context,
                  heading: "Deleted",
                  title: 'Your entry has been deleted\nsuccessfully',
                  onTap: () {
                    Get.close(2);
                  },
                );
              }
            } else {
              Get.close(1);
              Utils.snackBar('Credentials', 'Failed to delete credentials');
            }
          }).onError((error, stackTrace) {
            Get.close(1);
            Utils.snackBar("Error", error.toString());
          });
        });
      }
    } catch (error) {
      debugPrint(error.toString());
    }
  }
}
