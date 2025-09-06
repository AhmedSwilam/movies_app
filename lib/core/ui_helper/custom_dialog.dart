import 'package:flutter/material.dart';

import '../logic_helper/navigation_manager/navigation_manager.dart';


class CustomDialog extends StatelessWidget {
  final String title;
  final String content;
  final String? positiveButtonText;
  final VoidCallback? onPositiveButtonPressed;
  final String? negativeButtonText;
  final VoidCallback? onNegativeButtonPressed;

  const CustomDialog({
    super.key,
    required this.title,
    required this.content,
    this.positiveButtonText,
    this.onPositiveButtonPressed,
    this.negativeButtonText,
    this.onNegativeButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        if (negativeButtonText != null)
          TextButton(
            onPressed: onNegativeButtonPressed ?? () => NavigationManager.pop(),
            child: Text(negativeButtonText!),
          ),
        if (positiveButtonText != null)
          TextButton(
            onPressed: onPositiveButtonPressed ?? () => NavigationManager.pop(),
            child: Text(positiveButtonText!),
          ),
      ],
    );
  }
}
