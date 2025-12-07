import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';

// 
Future<String> applyCourse(int courseId) async {
  try {
    final dio = Dio();

    final data = {
      "USERID": lid, // from loginapi.dart (current logged-in user)
      "COURSEID": courseId,

    };
print(data);
    final response = await dio.post(
      '$baseurl/applycourse/api/', // <-- update your endpoint accordingly
      data: data,
      
      options: Options(headers: {"Content-Type": "application/json"}),
    );
print(response);
    if (response.statusCode == 200 || response.statusCode == 201) {
      print("-----------------------${response.data}");
      final message = response.data['message'] ?? "Application successful!";
      return message;
    } else {
      throw Exception('Failed to apply');
    }
  } catch (e) {
    print('❌ Error: $e');
    return "Error submitting application";
  }
}