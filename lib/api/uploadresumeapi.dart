import 'dart:typed_data';

import 'package:permission_handler/permission_handler.dart';
import 'package:file_picker/file_picker.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:carriera/api/registerapi.dart';

final Dio dio = Dio();

// Future<List<String>> uploadResume(BuildContext context) async {
//   try {
//     var status = await Permission.storage.request();
//     if (status.isDenied || status.isPermanentlyDenied) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Storage permission required to pick files.")),
//       );
//       return [];
//     }

//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg','docx'],
//     );

//     if (result != null) {
//       String path = result.files.single.path!;
//       String fileName = result.files.single.name;

//       FormData formData = FormData.fromMap({
//         "resume": await MultipartFile.fromFile(path, filename: fileName),
//       });

//       Response response = await dio.post(
//         '$baseurl/uploadresume/api/',
//         data: formData,
//         options: Options(headers: {"Content-Type": "multipart/form-data"}),
//       );

//       if (response.statusCode == 200) {
//         List<String> skills = List<String>.from(response.data['skills']);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Resume uploaded successfully!")),
//         );
//         return skills;
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Upload failed: ${response.statusCode}")),
//         );
//       }
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("No file selected.")),
//       );
//     }
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Error: $e")),
//     );
//   }

//   return [];
// }


Future<List<String>> uploadResume(BuildContext context) async {
  try {
    // Permissions for Android 13+
    await Permission.photos.request();
    await Permission.videos.request();
    await Permission.audio.request();

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg', 'docx'],
      withData: true, // <--- IMPORTANT for Android 11+
    );

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No file selected.")),
      );
      return [];
    }

    Uint8List? bytes = result.files.single.bytes;
    String fileName = result.files.single.name;

    FormData formData = FormData.fromMap({
      "resume": MultipartFile.fromBytes(bytes!, filename: fileName),
    });

    Response response = await dio.post(
      "$baseurl/uploadresume/api/",
      data: formData,
    );

    if (response.statusCode == 200) {
      List<String> skills = List<String>.from(response.data['skills']);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Resume uploaded successfully!")),
      );
      return skills;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload failed: ${response.statusCode}")),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: $e")),
    );
  }

  return [];
}
