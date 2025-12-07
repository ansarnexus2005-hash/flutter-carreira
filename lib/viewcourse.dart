import 'package:carriera/api/registerapi.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ViewCoursePage extends StatefulWidget {
  @override
  _ViewCoursePageState createState() => _ViewCoursePageState();
}

class _ViewCoursePageState extends State<ViewCoursePage> {
  List<Map<String, dynamic>> fullData = [];
  List<String> courseList = [];
  List<String> collegeList = [];

  String? selectedCourse;
  String? selectedCollege;

  Map<String, dynamic>? selectedResult;

  @override
  void initState() {
    super.initState();
    fetchAllCourses();
  }

  // ---------------- FETCH ALL COURSES ----------------
  Future<void> fetchAllCourses() async {
    try {
      Response response = await dio.get('$baseurl/viewcollegecourse/api/');

      if (response.statusCode == 200) {
        fullData = List<Map<String, dynamic>>.from(response.data);

        // Extract unique course categories
        courseList = fullData
            .map((item) => item["category"].toString())
            .toSet()
            .toList();

        setState(() {});
      }
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  // ---------------- FILTER COLLEGES BY COURSE ----------------
  void filterColleges() {
    collegeList = fullData
        .where((item) => item["category"] == selectedCourse)
        .map((item) => item["college"]["collegeName"].toString())
        .toSet()
        .toList();

    selectedCollege = null;
    selectedResult = null;

    setState(() {});
  }

  // ---------------- FINAL RESULT ----------------
  void showFinalResult() {
    selectedResult = fullData.firstWhere(
      (item) =>
          item["category"] == selectedCourse &&
          item["college"]["collegeName"] == selectedCollege,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: BackButton(color: Colors.white),
        title: Text("View Course",
            style: TextStyle(fontSize: 22, color: Colors.white)),
        centerTitle: true,
      ),

      // ---------------- BACKGROUND ----------------
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade400, Colors.purple.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),

            child: ListView(
              children: [
                // ---------------- MAIN CARD ----------------
                Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18)),
                  child: Padding(
                    padding: EdgeInsets.all(20),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Select Course",
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade800)),

                        SizedBox(height: 15),

                        // -------- COURSE DROPDOWN --------
                        DropdownButtonFormField(
                          decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15)),
                              labelText: "Choose Course"),
                          value: selectedCourse,
                          items: courseList.map((course) {
                            return DropdownMenuItem(
                                value: course,
                                child: Text(course.toUpperCase()));
                          }).toList(),
                          onChanged: (value) {
                            selectedCourse = value;
                            filterColleges();
                          },
                        ),

                        SizedBox(height: 20),

                        // -------- COLLEGE DROPDOWN --------
                        if (collegeList.isNotEmpty)
                          DropdownButtonFormField(
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15)),
                                labelText: "Choose College"),
                            value: selectedCollege,
                            items: collegeList.map((college) {
                              return DropdownMenuItem(
                                  value: college, child: Text(college));
                            }).toList(),
                            onChanged: (value) {
                              selectedCollege = value;
                              showFinalResult();
                            },
                          ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 25),

                // ---------------- RESULT CARD ----------------
                if (selectedResult != null)
                  Card(
                    elevation: 10,
                    color: Colors.white.withOpacity(0.95),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                    child: Padding(
                      padding: EdgeInsets.all(18),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Course Details",
                              style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple.shade800)),

                          SizedBox(height: 15),

                          Text("📘 Course : ${selectedResult!["category"]}",
                              style: TextStyle(fontSize: 18)),

                          Text("⏳ Duration : ${selectedResult!["duration"]}",
                              style: TextStyle(fontSize: 18)),

                          SizedBox(height: 10),

                          Text("🏫 College : ${selectedResult!["college"]["collegeName"]}",
                              style: TextStyle(fontSize: 18)),

                          Text("✉️ Email : ${selectedResult!["college"]["Email"]}",
                              style: TextStyle(fontSize: 18)),

                          Text("📞 Phone : ${selectedResult!["college"]["PhoneNo"]}",
                              style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
