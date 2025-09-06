import 'dart:convert';
import 'dart:io';

import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';

import '../widgets/custom_network_image.dart';

enum ImageSourceType { network, file, asset, memory }

class ImageViewerService {
  static void showImage({
    required BuildContext context,
    required String imagePath,
    required ImageSourceType sourceType,
    bool useSafeArea = true,
    bool swipeDismissible = true,
    bool doubleTapZoomable = true,
    bool immersive = false,
    Color backgroundColor = Colors.black,
    Color closeButtonColor = Colors.white,
  }) {
    late ImageProvider imageProvider;
    switch (sourceType) {
      case ImageSourceType.network:
        imageProvider = NetworkImage(imagePath);
        break;
      case ImageSourceType.file:
        imageProvider = FileImage(File(imagePath));
        break;
      case ImageSourceType.asset:
        imageProvider = AssetImage(imagePath);
        break;
      case ImageSourceType.memory:
        imageProvider = MemoryImage(Base64Decoder().convert(imagePath));
        break;
    }

    showImageViewer(
      context,
      imageProvider,
      useSafeArea: useSafeArea,
      swipeDismissible: swipeDismissible,
      doubleTapZoomable: doubleTapZoomable,
      immersive: immersive,
      backgroundColor: backgroundColor,
      closeButtonColor: closeButtonColor,
    );
  }

  static void showNetworkImage({
    required BuildContext context,
    required String imageUrl,
    bool useSafeArea = true,
    bool swipeDismissible = true,
    bool doubleTapZoomable = true,
    bool immersive = false,
    Color backgroundColor = Colors.black,
    Color closeButtonColor = Colors.white,
  }) {
    showImage(
      context: context,
      imagePath: imageUrl,
      sourceType: ImageSourceType.network,
      useSafeArea: useSafeArea,
      swipeDismissible: swipeDismissible,
      doubleTapZoomable: doubleTapZoomable,
      immersive: immersive,
      backgroundColor: backgroundColor,
      closeButtonColor: closeButtonColor,
    );
  }

  static void showFileImage({
    required BuildContext context,
    required String filePath,
    bool useSafeArea = true,
    bool swipeDismissible = true,
    bool doubleTapZoomable = true,
    bool immersive = false,
    Color backgroundColor = Colors.black,
    Color closeButtonColor = Colors.white,
  }) {
    showImage(
      context: context,
      imagePath: filePath,
      sourceType: ImageSourceType.file,
      useSafeArea: useSafeArea,
      swipeDismissible: swipeDismissible,
      doubleTapZoomable: doubleTapZoomable,
      immersive: immersive,
      backgroundColor: backgroundColor,
      closeButtonColor: closeButtonColor,
    );
  }

  static Widget buildTappableImage({
    required BuildContext context,
    required String imagePath,
    required ImageSourceType sourceType,
    Widget? customImageWidget,
    bool useSafeArea = true,
    bool swipeDismissible = true,
    bool doubleTapZoomable = true,
    bool immersive = false,
    Color backgroundColor = Colors.black,
    Color closeButtonColor = Colors.white,
  }) {
    // Default image widget if none provided
    Widget defaultImage;
    switch (sourceType) {
      case ImageSourceType.network:
        defaultImage = CustomNetworkImage(image: imagePath);
        break;
      case ImageSourceType.file:
        defaultImage = Image.file(File(imagePath), fit: BoxFit.cover);
        break;
      case ImageSourceType.asset:
        defaultImage = Image.asset(imagePath, fit: BoxFit.cover);
        break;
      case ImageSourceType.memory:
        defaultImage = Image.memory(Base64Decoder().convert(imagePath));
        break;
    }

    return GestureDetector(
      onTap: () => showImage(
        context: context,
        imagePath: imagePath,
        sourceType: sourceType,
        useSafeArea: useSafeArea,
        swipeDismissible: swipeDismissible,
        doubleTapZoomable: doubleTapZoomable,
        immersive: immersive,
        backgroundColor: backgroundColor,
        closeButtonColor: closeButtonColor,
      ),
      child: customImageWidget ?? defaultImage,
    );
  }

  static Widget buildTappableNetworkImage({
    required BuildContext context,
    required String imageUrl,
    Widget? customImageWidget,
    bool useSafeArea = true,
    bool swipeDismissible = true,
    bool doubleTapZoomable = true,
    bool immersive = false,
    Color backgroundColor = Colors.black,
    Color closeButtonColor = Colors.white,
  }) {
    return buildTappableImage(
      context: context,
      imagePath: imageUrl,
      sourceType: ImageSourceType.network,
      customImageWidget: customImageWidget,
      useSafeArea: useSafeArea,
      swipeDismissible: swipeDismissible,
      doubleTapZoomable: doubleTapZoomable,
      immersive: immersive,
      backgroundColor: backgroundColor,
      closeButtonColor: closeButtonColor,
    );
  }

  static Widget buildTappableFileImage({
    required BuildContext context,
    required String imagePath,
    Widget? customImageWidget,
    bool useSafeArea = true,
    bool swipeDismissible = true,
    bool doubleTapZoomable = true,
    bool immersive = false,
    Color backgroundColor = Colors.black,
    Color closeButtonColor = Colors.white,
  }) {
    return buildTappableImage(
      context: context,
      imagePath: imagePath,
      sourceType: ImageSourceType.file,
      customImageWidget: customImageWidget,
      useSafeArea: useSafeArea,
      swipeDismissible: swipeDismissible,
      doubleTapZoomable: doubleTapZoomable,
      immersive: immersive,
      backgroundColor: backgroundColor,
      closeButtonColor: closeButtonColor,
    );
  }
}
