import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';

Future<Map<String, dynamic>?> submitQuizResults({
  required int userId,
  required int companyId,
  required Map<int, String> selectedAnswers,
}) async {
  try {
    final dio = Dio();

    // Convert selectedAnswers map to a list
    final List<Map<String, dynamic>> answers = selectedAnswers.entries.map((entry) {
      return {
        "question_id": entry.key,
        "selected_option": entry.value,
      };
    }).toList();

    final data = {
      "USERID": userId,
      "COMPANYID": companyId,
      "answers": answers,
    };

    final response = await dio.post(
  "$baseurl/submitquiz/api/",
  data: data,
  options: Options(
    headers: {"Content-Type": "application/json"},
  ),
);


     if (response.statusCode == 200) {
      

      print("✅ Quiz submitted successfully!");
      print("gdddddddddddddddddddddd");
      print("Score: ${response.data['score']}");
      print("Passed: ${response.data['passed']}");
      print("userid: ${response.data['userid']}");
      print("companyid: ${response.data['companyid']}");

     


      // ✅ Return backend data to use in UI
      return {
        "score": response.data['score'],
        "passed": response.data['passed'],
        "userid":response.data['userid'],
        "companyid":response.data['companyid']
      };
    } else {
      print("⚠️ Failed to submit quiz: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("❌ Error submitting quiz: $e");
    return null;
  }
}