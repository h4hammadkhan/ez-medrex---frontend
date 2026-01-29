import 'package:ez_medrex/data/network/network_api_service.dart';
import 'package:ez_medrex/res/app_url/app_url.dart';

class CredsRepository {
  final _network = NetworkApiService();

  Future<dynamic> creteCredentials(var data, String token) async {
    dynamic response = await _network.postApiWithHeaders(
        AppUrl.createCredentials, data, token);
    return response;
  }

  Future<dynamic> getCredentials(String token) async {
    dynamic response =
        await _network.getApiWithHeaders(AppUrl.getCredentials, token);
    return response;
  }

  Future<dynamic> searchCredentials(String token, String name) async {
    dynamic response = await _network.getApiWithHeaders(
        "${AppUrl.searchCredentials}$name", token);
    return response;
  }

  Future<dynamic> updateCredentials(
      String credId, dynamic data, String token) async {
    dynamic response = await _network.postApiWithHeaders(
        AppUrl.updateCredential(credId), data, token);
    return response;
  }

  Future<dynamic> deleteCredentials(
    credId,
    token,
  ) async {
    dynamic response = await _network.deleteApiWithHeadersAndBody(
        AppUrl.deleteCredential(credId), token, {});
    return response;
  }
}
