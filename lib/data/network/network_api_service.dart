import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ez_medrex/data/exception/app_exceptions.dart';
import 'package:ez_medrex/data/network/base_api_service.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

class NetworkApiService extends BaseApiService {
  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 201:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 401:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 403:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 404:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 409:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 410:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 422:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 500:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 503:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;

      default:
        throw FetchDataException(
            "Error while communicating with server ${response.statusCode}");
    }
  }

  @override
  Future<dynamic> getApi(String url) async {
    dynamic responseJson;
    try {
      final response =
          await http.get(Uri.parse(url)).timeout(const Duration(seconds: 30));

      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    return responseJson;
  }

  @override
  Future<dynamic> getApiWithHeaders(String url, String token) async {
    dynamic responseJson;
    try {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': "Bearer $token",
      };
      final response = await http.get(Uri.parse(url), headers: headers).timeout(
            const Duration(
              seconds: 30,
            ),
          );
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    return responseJson;
  }

  @override
  Future<dynamic> getApiWithHeadersAndParam(
      String url, String param, String token) async {
    dynamic responseJson;
    try {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': "Bearer $token",
      };
      final response =
          await http.get(Uri.parse(url + param), headers: headers).timeout(
                const Duration(
                  seconds: 30,
                ),
              );
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    return responseJson;
  }

  @override
  Future<dynamic> postApi(String url, var data) async {
    dynamic responseJson;
    try {
      final response = await http
          .post(
            Uri.parse(
              url,
            ),
            body: data,
          )
          .timeout(
            const Duration(
              seconds: 30,
            ),
          );
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future<dynamic> postApiWithContentType(String url, var data,
      {String? initialToken}) async {
    dynamic responseJson;
    try {
      final headers = {
        'Content-Type': 'application/json',
      };
      if (initialToken != null) {
        headers['auth-token'] = initialToken;
      }

      final response = await http
          .post(
            Uri.parse(url),
            body: data,
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future<dynamic> postApiWithHeaders(
    String url,
    var data,
    token,
  ) async {
    dynamic responseJson;
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': "Bearer $token",
    };

    try {
      var request = http.Request('POST', Uri.parse(url));
      request.headers.addAll(headers);
      request.body = json.encode(data);

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future<dynamic> postApiWithoutData(String url, token) async {
    dynamic responseJson;
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': "Bearer $token",
    };
    try {
      var request = http.Request('POST', Uri.parse(url));
      request.headers.addAll(headers);

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      // sessionCookie = responsed.headers['set-cookie']!;
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future postMultiPartWithHeaderAndFiles(String url, data, XFile file,
      {String? token}) async {
    dynamic responseJson;
    final headers = {'Content-Type': "multipart/form-data"};
    token != null ? headers['Authorization'] = "Bearer $token" : null;
    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(headers);
      data.forEach((key, value) {
        request.fields[key] = value;
      });
      if (file.path != "") {
        String? mimeType =
            lookupMimeType(file.path) ?? 'application/octet-stream';
        final filePart = await http.MultipartFile.fromPath(
          "file",
          file.path,
          contentType: MediaType.parse(mimeType),
        );
        // final filePart = await http.MultipartFile.fromPath('file', file.path);
        request.files.add(filePart);
      }

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      // sessionCookie = responsed.headers['set-cookie']!;
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future postMultiPartWithHeaderAndMultipleFiles(
      String url, data, profile, files, String token) async {
    dynamic responseJson;
    final headers = {
      'Authorization': "Bearer $token",
      'Content-Type': "multipart/form-data"
    };
    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(headers);
      data.forEach((key, value) {
        request.fields[key] = value;
      });
      for (var file in files) {
        String? mimeType =
            lookupMimeType(file.path) ?? 'application/octet-stream';
        final filePart = await http.MultipartFile.fromPath(
          "file",
          file.path,
          contentType: MediaType.parse(mimeType),
        );
        // final filePart =
        //     await http.MultipartFile.fromPath('portfolioImage', file.path);
        request.files.add(filePart);
      }
      final filePart =
          await http.MultipartFile.fromPath('profileImage', profile.path);
      request.files.add(filePart);

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      // sessionCookie = responsed.headers['set-cookie']!;
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future postMutiPartWithMultipleMedia(
      String url, data, files, String token) async {
    dynamic responseJson;
    final headers = {
      'Authorization': "Bearer $token",
      'Content-Type': "multipart/form-data"
    };
    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(headers);
      data.forEach((key, value) {
        request.fields[key] = value;
      });
      for (var file in files) {
        String? mimeType =
            lookupMimeType(file.path) ?? 'application/octet-stream';
        final filePart = await http.MultipartFile.fromPath(
          "file",
          file.path,
          contentType: MediaType.parse(mimeType),
        );
        // final filePart = await http.MultipartFile.fromPath('media', file.path);
        request.files.add(filePart);
      }

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      // sessionCookie = responsed.headers['set-cookie']!;
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future putMultiPartWithHeaderAndFiles(
      String url, data, XFile file, String token) async {
    dynamic responseJson;
    final headers = {
      'Authorization': "Bearer $token",
      'Content-Type': "multipart/form-data"
    };
    try {
      var request = http.MultipartRequest('PUT', Uri.parse(url));
      request.headers.addAll(headers);
      data.forEach((key, value) {
        request.fields[key] = value;
      });
      if (file.path != "") {
        String? mimeType =
            lookupMimeType(file.path) ?? 'application/octet-stream';
        final filePart = await http.MultipartFile.fromPath(
          "file",
          file.path,
          contentType: MediaType.parse(mimeType),
        );
        // final filePart =
        //     await http.MultipartFile.fromPath('profileImage', file.path);
        request.files.add(filePart);
      }

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      // sessionCookie = responsed.headers['set-cookie']!;
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future putMultiPartWithHeaderAndMultipleFiles(
      String url, data, profile, files, String token) async {
    dynamic responseJson;
    final headers = {
      'Authorization': "Bearer $token",
      'Content-Type': "multipart/form-data"
    };
    try {
      var request = http.MultipartRequest('PUT', Uri.parse(url));
      request.headers.addAll(headers);
      data.forEach((key, value) {
        request.fields[key] = value;
      });
      for (var file in files) {
        if (file["type"] == "File") {
          final filePart = await http.MultipartFile.fromPath(
              'portfolioImage', file["xFile"].path);
          request.files.add(filePart);
        }
      }
      if (profile.path != "") {
        String? mimeType =
            lookupMimeType(profile.path) ?? 'application/octet-stream';
        final filePart = await http.MultipartFile.fromPath(
          "file",
          profile.path,
          contentType: MediaType.parse(mimeType),
        );
        // final filePart =
        //     await http.MultipartFile.fromPath('profileImage', profile.path);
        request.files.add(filePart);
      }

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      // sessionCookie = responsed.headers['set-cookie']!;
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }
    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future deleteApiWithHeadersAndBody(
      String url, String token, dynamic data) async {
    dynamic responseJson;
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': "Bearer $token",
    };
    try {
      var request = http.Request('DELETE', Uri.parse(url));
      request.headers.addAll(headers);
      request.body = json.encode(data);

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      // sessionCookie = responsed.headers['set-cookie']!;
      responseJson = returnResponse(responsed);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    // if (kDebugMode) {
    //   Logger.logInfo(responseJson.toString());
    // }
    return responseJson;
  }

  @override
  Future postApiWithHeadersAndParam(
      String url, String param, String token) async {
    dynamic responseJson;
    try {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': "Bearer $token",
      };
      final response = await http
          .post(
              Uri.parse(
                url + param,
              ),
              headers: headers)
          .timeout(
            const Duration(
              seconds: 30,
            ),
          );
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("No internet connection or server unreachable.");
    } on TimeoutException {
      throw RequestTimeOut("Request timed out. Please try again.");
    } on http.ClientException {
      throw ServerException("Failed to connect to the server.");
    } catch (e) {
      throw UnknownException("Unexpected error: ${e.toString()}");
    }

    return responseJson;
  }
}
