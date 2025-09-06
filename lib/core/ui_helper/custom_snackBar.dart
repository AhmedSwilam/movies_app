import 'package:flutter/material.dart';

import '../../constants/constants.dart';
import '../logic_helper/navigation_manager/navigation_manager.dart';


abstract class CustomSnackBar {
  static void showSnackBarAsBottomSheet(BuildContext context, String message) {
    showModalBottomSheet<void>(
      context: context,
      barrierColor: const Color.fromRGBO(0, 0, 0, 0),
      builder: (BuildContext context) {
        Future.delayed(const Duration(seconds: 3), () {
          try {
            NavigationManager.pop();
          } on Exception {}
        });
        return Container(
            color: Colors.grey.shade800,
            padding: const EdgeInsets.all(12),
            child: Wrap(children: [
              Text(
                message,
                style: AppTextStyles.size18W500White,
              )
            ]));
      },
    );
  }
}
