import 'dart:convert';

import 'package:curl_logger_dio_interceptor/curl_logger_dio_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../features/authentication/sign_in/presentation/pages/sign_in_page.dart';
import '../logic_helper/auth_interceptor.dart';
import '../logic_helper/local_data_source.dart';
import '../logic_helper/navigation_manager/navigation_manager.dart';
import '../models/base_response.dart';

class NetworkClient {
  final Dio _dio;
  final LocalDataSource _localDataSource;

  NetworkClient({
    required Dio dio,
    required String baseUrl,
    required LocalDataSource localDataSource,
    Duration timeout = const Duration(minutes: 2),
  }) : _dio = dio,
       _localDataSource = localDataSource {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: timeout,
      receiveTimeout: timeout,
      sendTimeout: timeout,
      validateStatus: (status) => status != null && status < 500,
      headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
    );

    // Pretty logger in debug mode
    if (kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          request: true,
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
          error: true,
          logPrint: (obj) => debugPrint(obj.toString()),
        ),
      );
    }
    _dio.interceptors.add(
      CurlLoggerDioInterceptor(
        printOnSuccess: true,
      ),
    );
    // Add auth interceptor
    _dio.interceptors.add(AuthInterceptor(localDataSource: localDataSource));
  }

  Future<BaseResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? fromJson,
    bool requiresAuth = true,
  }) async {
    return _performRequest<T>(
      () => _dio.get(endpoint, queryParameters: queryParameters, options: options),
      fromJson: fromJson,
    );
  }

  Future<BaseResponse<T>> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? fromJson,
    bool requiresAuth = true,
  }) async {
    return _performRequest<T>(
      () => _dio.post(endpoint, data: data, queryParameters: queryParameters, options: options),
      fromJson: fromJson,
    );
  }

  Future<BaseResponse<T>> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? fromJson,
    bool requiresAuth = true,
  }) async {
    return _performRequest<T>(
      () => _dio.put(endpoint, data: data, queryParameters: queryParameters, options: options),
      fromJson: fromJson,
    );
  }

  Future<BaseResponse<T>> delete<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? fromJson,
    bool requiresAuth = true,
  }) async {
    return _performRequest<T>(
      () => _dio.delete(endpoint, data: data, queryParameters: queryParameters, options: options),
      fromJson: fromJson,
    );
  }

  Future<BaseResponse<T>> _performRequest<T>(
    Future<Response> Function() requestExecutor, {
    T Function(dynamic data)? fromJson,
  }) async {
    try {
      final response = await requestExecutor();
      final responseData = response.data;

      print('📡 Response status: ${response.statusCode}');
      print('📡 Response data type: ${responseData.runtimeType}');

      if (responseData is Map<String, dynamic>) {
        final baseResponse = BaseResponse<T>.fromJson(responseData, fromJson, response.statusCode);

        if (baseResponse.statusCode == 401) {
          await _forceLogout();
        } else if (baseResponse.isSuccess == false &&
            (baseResponse.message?.toLowerCase().contains("authentication token is required") ?? false)) {
          print('🔒 Token expired detected from response body');
          await _forceLogout();
        } else if (baseResponse.isSuccess == false &&
            (baseResponse.message?.toLowerCase().contains("authentication token is expired") ?? false)) {
          await _forceLogout();
        }

        return baseResponse;
      }

      if (responseData is List) {
        return BaseResponse<T>(
          isSuccess: true,
          data: fromJson != null ? fromJson(responseData) : null,
          statusCode: response.statusCode,
        );
      }

      if (responseData is String) {
        final decodedData = jsonDecode(responseData);
        return BaseResponse<T>.fromJson(decodedData, fromJson, response.statusCode);
      }

      return BaseResponse<T>(
        isSuccess: false,
        message: 'Invalid response format: ${responseData.runtimeType}',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      print('❌ DioException: ${e.type} - ${e.message}');

      if (e.error == 'Authentication failed. Please sign in again.') {
        return BaseResponse<T>(isSuccess: false, message: e.error.toString(), statusCode: 401);
      }

      return _handleDioException<T>(e);
    } catch (e) {
      print('❌ Unexpected error: $e');
      return BaseResponse<T>(isSuccess: false, message: 'Unexpected error: ${e.toString()}', statusCode: 0);
    }
  }

  Future<void> _forceLogout() async {
    await _localDataSource.clearUserCache();
    await _localDataSource.setRememberUser(false);
    final navigator = NavigationManager.navigatorKey.currentState;
    if (navigator != null) {
      navigator.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => SignInPage()), (route) => false);
      print('✅ Forced logout due to expired token');
    } else {
      print('❌ navigatorKey is null, cannot navigate');
    }
  }

  BaseResponse<T> _handleDioException<T>(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return BaseResponse<T>(isSuccess: false, message: 'Request timeout', statusCode: 408);

      case DioExceptionType.badResponse:
        if (e.response != null && e.response!.data is Map<String, dynamic>) {
          return BaseResponse<T>.fromJson(e.response!.data, null, e.response!.statusCode);
        }
        return BaseResponse<T>(
          isSuccess: false,
          message: 'Server error: ${e.response?.statusCode}',
          statusCode: e.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return BaseResponse<T>(isSuccess: false, message: 'Request canceled', statusCode: 0);

      case DioExceptionType.connectionError:
        return BaseResponse<T>(isSuccess: false, message: 'Connection error', statusCode: 0);

      default:
        return BaseResponse<T>(
          isSuccess: false,
          message: 'Network error: ${e.message ?? 'Unknown error'}',
          statusCode: e.response?.statusCode ?? 0,
        );
    }
  }
}
