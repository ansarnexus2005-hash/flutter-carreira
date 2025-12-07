import 'package:carriera/api/loginapi.dart';
import 'package:dio/dio.dart';
import 'package:carriera/api/registerapi.dart'; // contains baseUrl

Future<Map<String, dynamic>?> getUserProfile() async {
  try {
    final response = await Dio().get('$baseurl/profile/api/$lid/');
    if (response.statusCode == 200) {
      return response.data;
    }
  } catch (e) {
    print("Error fetching profile: $e");
  }
  return null;
}
