import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

import 'custom_loading_widget.dart';

class CustomNetworkImage extends StatelessWidget {
  final String image;
  final double? width;
  final double? height;

  const CustomNetworkImage({
    super.key,
    required this.image,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      image,
      fit: BoxFit.cover,
      width: width,
      height: height,
      loadingBuilder: (context, url, progress) => CustomLoadingWidget(),
      errorBuilder: (context, url, error) => Icon(
        Iconsax.image_outline,
        size: Size(width ?? 24.0, height ?? 24.0).longestSide,
      ),
    );
  }
}
