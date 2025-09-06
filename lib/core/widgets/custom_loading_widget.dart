import 'package:flutter/material.dart';

import '../../constants/constants.dart';

class CustomLoadingWidget extends StatelessWidget {
  final double? size;

  const CustomLoadingWidget({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: size,
        width: size,
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}
