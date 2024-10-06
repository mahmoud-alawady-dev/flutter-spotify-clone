import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

void showSnackBar(BuildContext context, String content) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(content)));
}

Future<File?> pickAudio() async {
  try {
    final res = await FilePicker.platform
        .pickFiles(type: FileType.audio, compressionQuality: 0);
    if (res != null) {
      return File(res.files.first.xFile.path);
    } else {
      return null;
    }
  } catch (e) {
    debugPrint(e.toString());
    return null;
  }
}

Future<File?> pickImage() async {
  try {
    final res = await FilePicker.platform
        .pickFiles(type: FileType.image, compressionQuality: 0);
    if (res != null) {
      return File(res.files.first.xFile.path);
    } else {
      return null;
    }
  } catch (e) {
    debugPrint('### ${e.toString()}');
    return null;
  }
}
