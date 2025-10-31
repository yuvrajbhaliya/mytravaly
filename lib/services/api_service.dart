import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mytravaly/config/app_config.dart';

class ApiService {

  static final Dio _dio =  Dio()
    ..options.headers[HttpHeaders.contentTypeHeader] = 'application/json'
    ..options.headers['authtoken'] = AppConfig.token
    //..options.headers['visitortoken'] = AppConfig.token
    ..options.followRedirects = false
    ..options.baseUrl = AppConfig.baseURL
    ..interceptors.add(LogInterceptor());

  static Future commonPost(endPoint,data) async {
    try {
      _dio.options.headers['visitortoken'] = await getToken();
      final response = await _dio.post(
          endPoint,
        data: data
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final res = response.data;
        return res;
      } else {
        throw Exception('Failed to load hotels');
      }
    } on DioException catch (e) {
      throw Exception('Dio Error: ${e.message}');
    }
  }

  static Future<String> getToken() async {
    try {
      final response = await _dio.post(
        '/',
        data: {
          "action": "deviceRegister",
          "deviceRegister": {
            "deviceModel": "RMX3521",
            "deviceFingerprint":
            "realme/RMX3521/RE54E2L1:13/RKQ1.211119.001/S.f1bb32-7f7fa_1:user/release-keys",
            "deviceBrand": "realme",
            "deviceId": "RE54E2L1",
            "deviceName": "RMX3521_11_C.10",
            "deviceManufacturer": "realme",
            "deviceProduct": "RMX3521",
            "deviceSerialNumber": "unknown",
          },
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        return data['data']['visitorToken'];
      } else {
        throw Exception('Failed to load hotels');
      }
    } on DioException catch (e) {
      throw Exception('Dio Error: ${e.message}');
    }
  }
}
