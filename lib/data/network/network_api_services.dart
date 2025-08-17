import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:api_call/data/exception/exception.dart';
import 'package:api_call/data/network/base_api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:http/src/response.dart';

class NetworkApiService extends BaseApiServices {
  @override
  Future<dynamic> getRequest(String url) async {
    dynamic responseJson;

    if (kDebugMode) {
      print("--------url$url");
    }

    try {
      Response response = await get(Uri.parse(url)).timeout(
        const Duration(
          seconds: 10,
        ),
      );
      responseJson = returnResponse(response);
      return responseJson;
    } on SocketException {
      throw NoInternetException();
    } on TimeoutException {
      throw FetchDataException();
    }
  }

  @override
  Future<Response> postRequest(String url, Map<String, dynamic> data) {
    // TODO: implement postRequest
    throw UnimplementedError();
  }

  dynamic returnResponse(Response response) {
    if (kDebugMode) {
      print(response.statusCode);
    }

    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;

      case 401:
        throw BadRequestException(response.body.toString());
      case 404:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error occurred while communicating with server');
    }
  }
}
