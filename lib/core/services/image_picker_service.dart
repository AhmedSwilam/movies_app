import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:device_info_plus/device_info_plus.dart';

class ImagePickerService {
  static final ImagePicker _picker = ImagePicker();

  static Future<void> showImageSourceDialog({
    required BuildContext context,
    required Function(File file, String base64Image) onImageSelected,
  }) async {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('اختر مصدر الصورة'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('الكاميرا'),
                onTap: () async {
                  Navigator.pop(ctx);
                  await _handleImagePick(
                    source: ImageSource.camera,
                    onImageSelected: onImageSelected,
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text('المعرض'),
                onTap: () async {
                  Navigator.pop(ctx);
                  await _handleImagePick(
                    source: ImageSource.gallery,
                    onImageSelected: onImageSelected,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> _handleImagePick({
    required ImageSource source,
    required Function(File file, String base64Image) onImageSelected,
  }) async {
    if (!await _requestPermission(source)) return;

    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      final String filePath = pickedFile.path;

      // Compress the image aggressively
      final List<int>? compressedBytes = await FlutterImageCompress.compressWithFile(
        filePath,
        minWidth: 600,
        minHeight: 600,
        quality: 40,
        format: CompressFormat.jpeg, // Helps unify format
      );

      if (compressedBytes != null) {
        final base64Image = base64Encode(compressedBytes);
        onImageSelected(File(filePath), base64Image);
      } else {
        // Optional: handle compression failure
        debugPrint("Image compression failed");
      }
    }
  }

  static Future<bool> _requestPermission(ImageSource source) async {
    if (Platform.isIOS) return true;

    Permission permission;

    if (source == ImageSource.camera) {
      permission = Permission.camera;
    } else {
      // Handle gallery permission based on Android version
      if (Platform.isAndroid) {
        final androidInfo = await DeviceInfoPlugin().androidInfo;
        if (androidInfo.version.sdkInt >= 33) {
          // Android 13+ uses scoped storage
          permission = Permission.photos;
        } else {
          // Android 12 and below need storage permission
          permission = Permission.storage;
        }
      } else {
        permission = Permission.photos; // fallback
      }
    }

    if (await permission.isGranted) return true;

    if (await permission.isDenied) {
      final status = await permission.request();
      return status.isGranted;
    }

    if (await permission.isPermanentlyDenied) {
      openAppSettings();
    }

    return false;
  }
}