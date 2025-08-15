// lib/utils/file_utils.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wine_bubbles_now/core/constants.dart';


class FileUtils {
  static Future<File?> pickImage(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        return File(pickedFile.path);
      }
      return null;
    } catch (e) {
      debugPrint('Error picking image: $e');
      return null;
    }
  }

  static Future<File> saveFileToAppDir(File file, String fileName) async {
    final appDir = await getApplicationDocumentsDirectory();
    final savedFile = File('${appDir.path}/$fileName');
    await file.copy(savedFile.path);
    return savedFile;
  }

  static Future<String> getFilePath(String fileName) async {
    final appDir = await getApplicationDocumentsDirectory();
    return '${appDir.path}/$fileName';
  }

  static Future<bool> fileExists(String fileName) async {
    final appDir = await getApplicationDocumentsDirectory();
    return File('${appDir.path}/$fileName').exists();
  }

  static Future<void> deleteFile(String fileName) async {
    if (await fileExists(fileName)) {
      final appDir = await getApplicationDocumentsDirectory();
      await File('${appDir.path}/$fileName').delete();
    }
  }

  static String getFileExtension(String path) {
    return path.split('.').last.toLowerCase();
  }

  static bool isImageFile(String path) {
    final ext = getFileExtension(path);
    return AppConstants.imageExtensions.contains(ext);
  }

  static bool isVideoFile(String path) {
    final ext = getFileExtension(path);
    return AppConstants.videoExtensions.contains(ext);
  }
}