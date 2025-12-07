import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';

// 
Future<String> applyJob(int jobId) async {
  try {
    final dio = Dio();

    final data = {
      "USERID": lid, // from loginapi.dart
      "JOBID": jobId,
    };

    final response = await dio.post(
      '$baseurl/applyjob/api/',
      data: data,
      options: Options(headers: {"Content-Type": "application/json"}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("-----------------------${response.data}");
      final message = response.data['message'];
      return message; // return "You have already applied for this job" or success message
    } else {
      throw Exception('Failed to apply');
    }
  } catch (e) {
    print('❌ Error: $e');
    return "Error";
  }
}