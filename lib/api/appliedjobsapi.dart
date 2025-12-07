import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';

// 
class AppliedJobApi {
  Future<List<dynamic>> fetchAppliedJobs() async {
    try {
      final dio = Dio();

      print("🔹 Fetching applied jobs for USERID: $lid");

      final response = await dio.get(
        '$baseurl/view_applied_jobs/api/$lid/',
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      print("✅ Response Data: ${response.data}");

      if (response.statusCode == 200) {
        if (response.data is List) {
          return response.data;
        } else {
          return [];
        }
      } else {
        throw Exception('Failed to fetch applied jobs');
      }
    } catch (e) {
      print('❌ Error fetching applied jobs: $e');
      return [];
    }
  }
}