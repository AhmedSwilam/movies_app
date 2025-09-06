import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../../constants/constants.dart';
import '../../../../../core/models/base_response.dart';
import '../../../../../core/network/network_client.dart';
import '../../../../../core/network/network_info.dart';
import '../model/sign_in_response.dart';

class SignInRepository{
  final NetworkInfo _networkInfo;
  final NetworkClient _networkClient;

  SignInRepository({
    required NetworkInfo networkInfo,
    required NetworkClient networkClient,
  })  : _networkInfo = networkInfo,
        _networkClient = networkClient;

  Future<BaseResponse<UserSignInResponse>> login(
      Map<String, dynamic> requestData) async {
    if (!await _networkInfo.isConnected) {
      return _createNoConnectionResponse();
    }

    try {
      final response = await _networkClient.post<UserSignInResponse>(
        Apis.signIn,
        data: requestData,
        fromJson: (json) => UserSignInResponse.fromJson(json),
      );

      return response;
    } catch (e) {
      return _handleError<UserSignInResponse>(e);
    }
  }

  BaseResponse<T> _handleError<T>(dynamic error) {
    log('OnboardingRepository error: $error');

    if (error is DioException) {
      if (error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout) {
        return _createNoConnectionResponse<T>();
      }

      if (error.response?.data is Map<String, dynamic>) {
        return BaseResponse<T>.fromJson(
          error.response!.data,
          null,
        );
      }

      return BaseResponse<T>(
        isSuccess: false,
        message: 'Network error: ${error.message}',
      );
    }

    return BaseResponse<T>(
      isSuccess: false,
      message: 'Unexpected error: ${error.toString()}',
    );
  }

  BaseResponse<T> _createNoConnectionResponse<T>() {
    return BaseResponse<T>(
      isSuccess: false,
      message: "noConnectionError".tr(),
    );
  }

}