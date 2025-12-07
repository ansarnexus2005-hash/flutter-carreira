import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:carriera/login.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';


final dio=Dio();
Future<void> Viewvacancy(companyId) async {
  try{
    Response response= await dio.post('$baseurl/viewvacancys/api/',data: {"companyid": companyId, "userid": lid},);
  

    print(response);
    if (response.statusCode ==200 || response.statusCode == 201) {
     print('success');
    } else {
      throw Exception('failed to get');
    }
  } catch (e) {
    print(e.toString());
  }
}