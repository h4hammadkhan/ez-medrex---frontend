import 'dart:io';

import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/model/user/user_model.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/viewModels/controller/permission/permission_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileController extends GetxController {
  final authRepo = AuthRepository();
  final firstNameController = TextEditingController().obs;
  final middleNamepasswordController = TextEditingController().obs;
  final lastNamepasswordController = TextEditingController().obs;
  final phoneNumberController = TextEditingController().obs;
  final dobController = TextEditingController().obs;
  final userController = Get.put(UserController());
  UserPreferences userPreferences = UserPreferences();
  final permissionController = Get.put(PermissionController());
  RxBool loading = false.obs;
  final ImagePicker imagePicker = ImagePicker();
  Rx<XFile> file = XFile("").obs;

  setData() {
    firstNameController.value.text =
        userController.user.value.user?.firstName ?? "";
    middleNamepasswordController.value.text =
        userController.user.value.user?.middleName ?? "";
    lastNamepasswordController.value.text =
        userController.user.value.user?.lastName ?? "";
    phoneNumberController.value.text =
        userController.user.value.user?.phoneNumber ?? "";
    dobController.value.text = userController.user.value.user?.dob ?? "";
  }

  void getImages({bool oepnCamera = false}) async {
    bool status = Platform.isIOS
        ? true
        : await permissionController.requestPermission(oepnCamera: oepnCamera);
    if (status) {
      final XFile? selectedImage = await imagePicker.pickImage(
        source: oepnCamera ? ImageSource.camera : ImageSource.gallery,
      );
      if (selectedImage != null) {
        file.value = XFile(selectedImage.path);
      }
    }
  }

  void editProfile() {
    loading.value = true;
    Map data = {
      'firstName': firstNameController.value.text,
      'middleName': middleNamepasswordController.value.text,
      'lastName': lastNamepasswordController.value.text,
      'phoneNumber': phoneNumberController.value.text.toLowerCase(),
      'dob': dobController.value.text,
    };

    userPreferences.getUserToken().then((token) {
      authRepo
          .createProfile(data, file.value, token.toString(), "update")
          .then((value) {
        if (value["success"] == true) {
          userController.setUser(UserModel.fromJson(value["data"]));
          userPreferences.saveUserId(value["data"]["user"]["_id"]);

          notificationONOFF.value = value["data"]["user"]["notificationToggle"];
          Get.delete<EditProfileController>();
          // Get.to(() => const CreateSecurityQuestionsView());
          Get.close(1);
          Utils.snackBar('SignUp', "Profile updated successfully");
          loading.value = false;
        } else {
          loading.value = false;
          Utils.snackBar('SignUp', value["message"]);
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    });
  }
}
