import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../utils/contants/app_constans.dart';
import '../utils/contants/app_prefconstant.dart';
import 'sharedpref_service.dart';

enum Method { get, post, patch, delete }

class ApiDio {
  static final Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    ),
  );

  static Future<Map<String, String>> _getHeaders() async {
    final token = await SharedPrefService.getstring(AppPrefConst.token) ?? '';
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static Future<Map<String, dynamic>>? call({
    required String endPoint,
    required Method method,
    Map<String, dynamic>? queryParameters,
    Object? body,
    int expectedStatusCode = 200,
    Map<String, String>? headers,
    bool isAuthFunction = false,
  }) async {
    try {
      final url = '${AppConstants.apiBaseUrl}$endPoint';
      final mergedHeaders = headers ?? await _getHeaders();
      if (body is FormData) {
        mergedHeaders.remove('Content-Type');
      }

      // Debug logging only in development mode
      if (kDebugMode) {
        log('API Request: $method $url');
        log('Body: $body');
      }

      final response = await dio.request(
        url,
        data: body,
        queryParameters: queryParameters,
        options: Options(
          method: method.name.toUpperCase(),
          headers: mergedHeaders,
        ),
      );

      if (kDebugMode) {
        log('API Response: ${response.statusCode}');
      }

      if (response.statusCode == expectedStatusCode) {
        return {"error": false, "data": response.data};
      } else {
        return {
          "error": true,
          "msg": "Unexpected status code: ${response.statusCode}",
        };
      }
    } on SocketException catch (e) {
      if (kDebugMode) log("Network error: $e");
      return {"error": true, "msg": "No Internet Connection"};
    } on DioException catch (e) {
      if (kDebugMode) {
        log("API error: ${e.type} - ${e.message}");
        log("Response: ${e.response?.data}");
      }
      
      String errorMsg = "Something went wrong";
      if (e.response?.data is Map) {
        final data = e.response?.data as Map;
        if (data.containsKey('message')) {
          errorMsg = data['message'];
        } else if (data.containsKey('msg')) {
          errorMsg = data['msg'];
        }
      }
      
      return {"error": true, "msg": errorMsg};
    } catch (e, stackTrace) {
      if (kDebugMode) {
        log("Unexpected error: $e");
        log("Stack trace: $stackTrace");
      }
      return {"error": true, "msg": "An unexpected error occurred"};
    }
  }
}
