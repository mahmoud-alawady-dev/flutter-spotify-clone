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

String colorToHex(Color c) {
  return '${c.red.toRadixString(16).padLeft(2, '0')}${c.green.toRadixString(16).padLeft(2, '0')}${c.blue.toRadixString(16).padLeft(2, '0')}';
}

Color hexToColor(String h) {
  return Color(int.parse(h, radix: 16) + 0xFF000000);
}

String formatDuration(Duration duration) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  String hours = twoDigits(duration.inHours);
  String minutes = twoDigits(duration.inMinutes.remainder(60));
  String seconds = twoDigits(duration.inSeconds.remainder(60));

  if (duration.inHours > 0) {
    return '$hours:$minutes:$seconds'; // hh:mm:ss
  } else {
    return '$minutes:$seconds'; // mm:ss
  }
}
