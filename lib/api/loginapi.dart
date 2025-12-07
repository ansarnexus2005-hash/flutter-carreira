import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:carriera/homepage.dart';

final Dio dio = Dio();

int? lid;
String? userType;

Future<void> LoginView(String username, String password, BuildContext context) async {
  try {
    Response response = await dio.post(
      '$baseurl/user/loginpageapi/',
      data: {"username": username, "password": password},
    );

    int? res = response.statusCode;

    if (res == 200 || res == 201) {
      userType = response.data['user_type'];
      print(userType);
      lid = response.data['login_id'] is int
          ? response.data['login_id']
          : int.tryParse(response.data['login_id'].toString());

      // ✅ Normalize value
      if (userType =="USER") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login Successful")),
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Unauthorized user type: ${userType ?? 'null'}")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login failed: ${response.data['message']}")),
      );
    }
  } catch (e) {
    print("Login Error: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Login error: $e")),
    );
  }
}
