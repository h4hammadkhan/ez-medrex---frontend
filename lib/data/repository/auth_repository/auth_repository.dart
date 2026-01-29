import 'package:ez_medrex/data/network/network_api_service.dart';
import 'package:ez_medrex/res/app_url/app_url.dart';
import 'package:ez_medrex/utils/global.dart';

class AuthRepository {
  final _network = NetworkApiService();

  Future<dynamic> loginApi(var data) async {
    dynamic response = await _network.postApiWithContentType(AppUrl.login, data,
        initialToken: initialToken);
    return response;
  }

  Future<dynamic> logoutApi(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.logout, data, token);
    return response;
  }

  Future<dynamic> securityVerification(var data) async {
    dynamic response = await _network.postApiWithContentType(
        AppUrl.asnwerVerification, data,
        initialToken: initialToken);
    return response;
  }

  Future<dynamic> signupApi(var data) async {
    dynamic response = await _network.postApiWithContentType(
        AppUrl.signup, data,
        initialToken: initialToken);
    return response;
  }

  Future<dynamic> forgotPassword(var data) async {
    dynamic response = await _network.postApiWithContentType(
        AppUrl.sendOtp, data,
        initialToken: initialToken);
    return response;
  }

  Future<dynamic> resendOtp(var data) async {
    dynamic response = await _network.postApiWithContentType(
        AppUrl.sendOtp, data,
        initialToken: initialToken);
    return response;
  }

  Future<dynamic> verifyOptCode(var data) async {
    dynamic response = await _network.postApiWithContentType(
        AppUrl.verifyOtp, data,
        initialToken: initialToken);
    return response;
  }

  Future<dynamic> socialLogin(var data) async {
    dynamic response = await _network.postApiWithContentType(
        AppUrl.socialLogin, data,
        initialToken: initialToken);
    return response;
  }

  Future<dynamic> getSecurityQuestions(String token,
      {bool parem = false}) async {
    dynamic response = await _network.getApiWithHeaders(
        parem
            ? "${AppUrl.getSecurityQuestions}?ansRequired=true"
            : AppUrl.getSecurityQuestions,
        token);
    return response;
  }

  Future<dynamic> submitSecurityQuestions(
      var data, String token, String parem) async {
    dynamic response = await _network.postApiWithHeaders(
        "${AppUrl.submitSecurityQuestions}?type=$parem", data, token);
    return response;
  }

  Future<dynamic> verifyToken(String token) async {
    dynamic response =
        await _network.postApiWithoutData(AppUrl.verifyToken, token);
    return response;
  }

  Future<dynamic> deleteAccount(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.deleteAccount, token);
    return response;
  }

  Future<dynamic> verifyForgotOtp(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.verifyForgotOtp, data, token);
    return response;
  }

  Future<dynamic> resetPassword(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.resetPassword, data, token);
    return response;
  }

  Future<dynamic> changePassword(var data, String token) async {
    dynamic response =
        await _network.postApiWithHeaders(AppUrl.changePassword, data, token);
    return response;
  }

  Future<dynamic> toggleNotifiation(String token) async {
    dynamic response =
        await _network.postApiWithoutData(AppUrl.toggleNotification, token);
    return response;
  }

  Future<dynamic> createProfile(
      var data, file, String token, String parem) async {
    dynamic response = await _network.postMultiPartWithHeaderAndFiles(
        "${AppUrl.createProfile}?type=$parem", data, file,
        token: token);
    return response;
  }

  Future<dynamic> updateUserProfile(var data, file, String token) async {
    dynamic response = await _network.putMultiPartWithHeaderAndFiles(
        AppUrl.updateUserProfile, data, file, token);
    return response;
  }
}
