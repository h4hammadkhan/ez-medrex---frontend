import 'package:ez_medrex/model/user/user_model.dart';
import 'package:ez_medrex/res/app_url/app_url.dart';
import 'package:ez_medrex/res/assets/assets_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  Rx<UserModel> user = UserModel().obs;

  setUser(UserModel data) {
    user.value = data;
  }

  // setUserExpireSubscriptionValue(bool value) {
  //   user.value.user?.isSubscribed = value;
  //   user.value.user?.socketId = null;
  //   update();
  // }

  void clearUser() {
    user.value = UserModel();
  }

  DecorationImage getProfileImage() {
    final profileImage = user.value.user?.profilePicture?.url;
    if (profileImage == null ||
        profileImage.isEmpty ||
        profileImage == "null") {
      return const DecorationImage(
        scale: 3,
        image: AssetImage(
          AssetsImages.profileIcon,
        ),
        fit: BoxFit.scaleDown,
      );
    } else {
      return DecorationImage(
        image: NetworkImage(
          '${AppUrl.imageUrl}$profileImage',
        ),
        fit: BoxFit.cover,
      );
    }
  }

  String getProfileImagePath() {
    final profileImage = user.value.user?.profilePicture?.url;
    if (profileImage == null ||
        profileImage.isEmpty ||
        profileImage == "null") {
      return AssetsImages.profileIcon;
    } else {
      return '${AppUrl.imageUrl}$profileImage';
    }
  }
}
