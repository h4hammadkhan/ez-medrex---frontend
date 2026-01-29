import 'dart:convert';

import 'package:ez_medrex/model/credentials/credentials_model.dart';
import 'package:ez_medrex/model/remember_me/remember_me_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  Future<bool> saveUserId(userID) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('EzMedrexUserID', userID.toString());
    return true;
  }

  Future<String> getUserId() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? userID = sp.getString('EzMedrexUserID');
    return userID ?? "";
  }

  Future<bool> saveUserToken(token) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('EzMedrexToken', token.toString());
    return true;
  }

  Future<bool> saveOnboardingStatus(bool value) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setBool("EzMedrexHasSeenOnboarding", value);
    return true;
  }

  Future<bool> getOnboardingStatus() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    bool status = sp.getBool("EzMedrexHasSeenOnboarding") ?? false;
    return status;
  }

  Future<String> getUserToken() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? token = sp.getString('EzMedrexToken');
    return token.toString();
  }

  Future<bool> removeUserToken() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.remove('EzMedrexToken');
    return true;
  }

  Future<bool> removeAll() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.clear();
    return true;
  }

  Future<bool> clearAllExceptOnboardStateAndRememberMe() async {
    // Get SharedPreferences instance
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();

    // Retrieve current onboarding status and remember me data
    final bool onboardingStatus = await getOnboardingStatus();
    final RememberMeModel rememberMe = await getRemberMe();

    // Clear all data in SharedPreferences
    await sharedPreferences.clear();

    // Save the onboarding status and remember me data back
    await saveOnboardingStatus(onboardingStatus);
    await remeberMe(
      rememberMe.email == "null" ? "" : rememberMe.email.toString(),
      rememberMe.password == "null" ? "" : rememberMe.password.toString(),
      rememberMe.remeber ?? false,
    );

    return true;
  }

  Future<bool> remeberMe(String email, String password, bool isRemember) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.setString("EzMedrexEmail", email);
    await sp.setString("EzMedrexPassword", password);
    await sp.setBool("EzMedrexIsRemember", isRemember);
    return true;
  }

  Future<bool> clearRemeberMe() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.remove("EzMedrexEmail");
    await sp.remove("EzMedrexPassword");
    await sp.remove("EzMedrexIsRemember");
    return true;
  }

  Future<RememberMeModel> getRemberMe() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? email = sp.getString("EzMedrexEmail") ?? "";
    String? password = sp.getString("EzMedrexPassword") ?? "";
    bool? remember = sp.getBool("EzMedrexIsRemember") ?? false;
    RememberMeModel rememberData =
        RememberMeModel(email: email, password: password, remeber: remember);
    return rememberData;
  }

  // temporarily store credentials
  Future<bool> storeCreds(CredsData credsData) async {
    try {
      SharedPreferences sp = await SharedPreferences.getInstance();
      bool status = await hasStoredCreds();
      if (status) {
        return false;
      } else {
        CredModel credModel = CredModel(data: [credsData]);
        String credModelString = json.encode(credModel.toJson());
        sp.setString("EzMedrexCreds", credModelString);
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  // temporarily store credentials
  Future<bool> updateStoredCreds(CredsData credsData) async {
    try {
      SharedPreferences sp = await SharedPreferences.getInstance();
      CredModel credModel = CredModel(data: [credsData]);
      String credModelString = json.encode(credModel.toJson());
      sp.setString("EzMedrexCreds", credModelString);

      return true;
    } catch (e) {
      return false;
    }
  }

  // get temporarily stored credentials
  Future<CredModel> getStoredCreds() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String credModelString = sp.getString("EzMedrexCreds") ?? "";
    if (credModelString.isEmpty) {
      return CredModel(data: []);
    } else {
      return CredModel.fromJson(json.decode(credModelString));
    }
  }

  // remove temporarily stored credentials
  Future<bool> removeStoredCreds() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.remove("EzMedrexCreds");
    return true;
  }

  // check if credentials are stored
  Future<bool> hasStoredCreds() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String credModelString = sp.getString("EzMedrexCreds") ?? "";
    if (credModelString.isEmpty) {
      return false;
    } else {
      return true;
    }
  }
}
