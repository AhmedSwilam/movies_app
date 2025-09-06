import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../../features/authentication/sign_in/presentation/pages/sign_in_page.dart';
import 'local_data_source.dart';
import 'navigation_manager/navigation_manager.dart';

class AuthInterceptor extends Interceptor {
  final LocalDataSource localDataSource;
  Completer<void>? _refreshCompleter;
  bool _hasNavigatedToLogin = false;

  AuthInterceptor({required this.localDataSource});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      // Skip auth for login/register endpoints
      if (_isAuthEndpoint(options.path)) {
        print('🔓 Auth endpoint detected: ${options.path} - skipping token attachment');

        // Still attach language for auth endpoints
        final lang = await localDataSource.getLanguageCode();
        if (lang != null && lang.isNotEmpty) {
          options.headers['Lang'] = lang;
        }

        return handler.next(options);
      }

      // Attach token for protected endpoints
      final user = await localDataSource.getCachedUser();
      final token = user.data?.tokenUser?.token;

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
        print('🔑 Token attached for ${options.path}: ${token.substring(0, 20)}...');
      } else {
        print('⚠️ No token found for protected endpoint: ${options.path}');
      }

      // Attach language
      final lang = await localDataSource.getLanguageCode();
      if (lang != null && lang.isNotEmpty) {
        options.headers['Lang'] = lang;
      }

      handler.next(options);
    } catch (e) {
      print('❌ Error in onRequest: $e');
      handler.next(options);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    print('🚨 Network error: ${err.response?.statusCode} - ${err.message}');

    if (err.response?.statusCode == 401 && !_isAuthEndpoint(err.requestOptions.path)) {
      print('🔒 401 detected on: ${err.requestOptions.path}');

      if (!_hasNavigatedToLogin) {
        _hasNavigatedToLogin = true;

        // 🚀 Navigate immediately, even if user is deep in the app
        final navigator = NavigationManager.navigatorKey.currentState;
        if (navigator != null) {
          // Clear cache before navigation
          await localDataSource.clearUserCache();
          await localDataSource.setRememberUser(false);

          _handleLogout();
          print('✅ Redirected to SignInPage');
        } else {
          print('❌ navigatorKey.currentState is NULL');
        }

        // Reset flag after short delay to allow future 401 navigations
        Future.delayed(const Duration(seconds: 2), () {
          _hasNavigatedToLogin = false;
        });
      }

      // Reject with controlled error
      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          error: 'Authentication failed. Please sign in again.',
          type: DioExceptionType.badResponse,
          response: err.response,
        ),
      );
    } else if (err.message == "Authentication token is required"){
      _handleLogout();
    }

    handler.next(err);
  }

  bool _isAuthEndpoint(String path) {
    final authEndpoints = ['/Login'];
    return authEndpoints.any((endpoint) => path.toLowerCase().contains(endpoint.toLowerCase()));
  }

  Future<void> _handleLogout() async {
    await localDataSource.clearUserCache();
    await localDataSource.setRememberUser(false);
    final navigator = NavigationManager.navigatorKey.currentState;
    if (navigator != null) {
      navigator.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => SignInPage()),
            (route) => false,
      );
    }
  }
}