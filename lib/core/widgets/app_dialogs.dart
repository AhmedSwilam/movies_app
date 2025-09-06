import 'dart:developer';
import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../constants/constants.dart';

class AppDialogs {
  AppDialogs._();

  static String? _lastMessage;

  static Future<void> showMessage(
      BuildContext context, {
        required String? message,
        bool isError = true,
        int duration = 3,
      }) async {
    if (message == _lastMessage) return;

    _lastMessage = message;
    message = _lastMessage ?? tr('unexpectedError'); // easy_localization
    log(message);

    await Flushbar(
      messageText: Text(
        message,
        textAlign: TextAlign.center,
        style: AppTextStyles.size18W500White,
      ),
      backgroundColor: isError ? AppColors.fireOpal : AppColors.emerald,
      flushbarPosition: FlushbarPosition.TOP,
      flushbarStyle: FlushbarStyle.GROUNDED,
      duration: Duration(seconds: duration),
    ).show(context);

    await Future.delayed(const Duration(seconds: 5)).then((_) {
      _lastMessage = null;
    });
  }

  static void showToast(
      BuildContext context, {
        required String? message,
        int duration = 1,
      }) {
    if (message == _lastMessage) return;

    _lastMessage = message;
    message = _lastMessage ?? tr('unexpectedError'); // easy_localization
    log(message);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Center(child: Text(message)),
        duration: Duration(seconds: duration),
        backgroundColor: AppColors.philippineGray,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 5)).then((_) {
      _lastMessage = null;
    });
  }
}
