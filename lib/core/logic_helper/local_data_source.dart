import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/authentication/sign_in/data/model/sign_in_response.dart';


abstract class LocalDataSource {
  Future<Unit> setUserLoginResponse(
      UserSignInResponse? userLoginModel); // Adjust the return type
  Future<UserSignInResponse> getCachedUser();
  Future<Unit> clearUserCache();
  Future<bool> setRememberUser(bool remember);
  Future<bool?> getRememberUser();
  Future<Unit> setLanguageCode(String languageCode);
  Future<String?> getLanguageCode();
  Future<Unit> setCameraSetting(bool isEnabled);
  Future<bool?> getCameraSetting();
}

const String CACHED_USER_LOGIN_RESPONSE = "CACHED_USER_LOGIN_RESPONSE";
const REMEMBER_USER = "REMEMBER_USER";
const LANGUAGE_SETTINGS = "LANGUAGE_SETTINGS";
const LOCATION_SETTINGS = "LOCATION_SETTINGS";
const CAMERA_SETTINGS = "CAMERA_SETTINGS";

class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<Unit> setUserLoginResponse(UserSignInResponse? userLoginModel) async {
    if (userLoginModel == null) {
      await sharedPreferences.remove(CACHED_USER_LOGIN_RESPONSE);
    } else {
      final userJson = json.encode(userLoginModel.toJson());
      await sharedPreferences.setString(CACHED_USER_LOGIN_RESPONSE, userJson);
    }
    return unit;
  }

  @override
  Future<Unit> setLanguageCode(String languageCode) async {
    await sharedPreferences.setString(LANGUAGE_SETTINGS, languageCode);
    return unit;
  }

  @override
  Future<Unit> setLocationSetting(bool isEnabled) async {
    await sharedPreferences.setBool(LOCATION_SETTINGS, isEnabled);
    return unit;
  }

  @override
  Future<Unit> setCameraSetting(bool isEnabled) async {
    await sharedPreferences.setBool(CAMERA_SETTINGS, isEnabled);
    return unit;
  }

  @override
  Future<UserSignInResponse> getCachedUser() async {
    final userJson = sharedPreferences.getString(CACHED_USER_LOGIN_RESPONSE);
    if (userJson != null) {
      final userMap = json.decode(userJson);
      return UserSignInResponse.fromJson(userMap);
    } else {
      return UserSignInResponse();
    }
  }

  @override
  Future<Unit> clearUserCache() async {
    await sharedPreferences.remove(CACHED_USER_LOGIN_RESPONSE);
    return unit;
  }

  @override
  Future<bool> setRememberUser(bool remember) async {
    await sharedPreferences.setBool(REMEMBER_USER, remember);
    return remember;
  }

  @override
  Future<bool?> getRememberUser() async {
    return sharedPreferences.getBool(REMEMBER_USER);
  }

  @override
  Future<String?> getLanguageCode() async {
    final value = sharedPreferences.get(LANGUAGE_SETTINGS);
    // Check if the value is of type String
    if (value is String) {
      return value;
    } else {
      // If not, handle the issue (return null or a default value, and clear the incorrect entry if necessary)
      await sharedPreferences.remove(LANGUAGE_SETTINGS);
      return null; // Return null if there's an invalid entry
    }
  }

  @override
  Future<bool?> getLocationSetting() async {
    return sharedPreferences.getBool(LOCATION_SETTINGS);
  }

  @override
  Future<bool?> getCameraSetting() async {
    return sharedPreferences.getBool(CAMERA_SETTINGS);
  }
}
