



import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';

Future<Response> Fetchcompanylist() async {
  try {
    final dio = Dio();
    final response = await dio.get('$baseurl/companylist/api/');
    print("📦 Company list response: ${response.data}");
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception('Failed to fetch company list');
    }
  } catch (e) {
    throw Exception('Error fetching company list: $e');
  }
}