import 'package:flutter/material.dart';

import '../../constants/constants.dart';

class AppDivider extends StatelessWidget {
  final double padding;

  const AppDivider({super.key, this.padding = 16.0});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2.0,
      margin: EdgeInsets.symmetric(vertical: padding),
      decoration: BoxDecoration(color: AppColors.antiFlashWhite),
    );
  }
}
