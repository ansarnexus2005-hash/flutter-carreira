



import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';

Future<Response> Fetchcertificate() async {
  try {
    final dio = Dio();
    print(lid);
    final response = await dio.get('$baseurl/CourseCertificates/api/$lid/');
    print("📦 Certificate list response: ${response.data}");
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception('Failed to fetch certificate list');
    }
  } catch (e) {
    throw Exception('Error fetching certificate list: $e');
  }
}
