import 'package:carriera/login.dart';
import 'package:carriera/register.dart';
import 'package:carriera/uploadmarklist.dart';
import 'package:carriera/uploadresume.dart';
import 'package:carriera/viewcolleges.dart';
import 'package:carriera/viewjobrole.dart';
import 'package:flutter/material.dart';

import 'homepage.dart' show HomePage;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     
      home:LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
