import 'dart:convert';
import 'dart:io';

class ImageUtils {
  static Future<List<String>> convertImagesToBase64(List<File> images) async {
    List<String> base64Images = [];

    for (File image in images) {
      try {
        List<int> imageBytes = await image.readAsBytes();
        String base64String = base64Encode(imageBytes);

        String extension = image.path.toLowerCase().split('.').last;
        String mimeType = _getMimeType(extension);

        String dataUri = 'data:$mimeType;base64,$base64String';
        base64Images.add(dataUri);
      } catch (e) {
        print('Error converting image to base64: $e');
      }
    }

    return base64Images;
  }

  static String _getMimeType(String extension) {
    switch (extension) {
      case 'png':
        return 'image/png';
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      case 'bmp':
        return 'image/bmp';
      case 'svg':
        return 'image/svg+xml';
      default:
        return 'image/jpeg';
    }
  }
}
