import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart';
import 'package:carriera/api/saveresultapi.dart';
import 'package:carriera/api/viewvacancyapi.dart';
import 'package:carriera/vacancy.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class QuizPage extends StatefulWidget {
  final int companyId;

  const QuizPage({super.key, required this.companyId});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List questions = [];
  Map<int, String> selectedAnswers = {};
  bool isLoading = true;
  int score = 0;
  bool submitted = false;
  bool? passed; // Variable to store if the user passed the quiz

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    try {
      final response = await Dio().get(
        '$baseurl/questions/api/${widget.companyId}/',
      );
      if (response.statusCode == 200) {
        setState(() {
          questions = response.data;
          print('{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}');
          print(questions);
          isLoading = false;
        });
      }
    } catch (e) {
      print("❌ Error fetching questions: $e");
      setState(() => isLoading = false);
    }
  }

  // void submitQuiz() async {
  //   int totalScore = 0;

  //   for (var q in questions) {
  //     final id = q['id'];
  //     final correct = q['ans'];
  //     final selected = selectedAnswers[id];

  //     if (selected != null && selected == correct) {
  //       totalScore += 1;
  //     }
  //   }

  //   final result = await submitQuizResults(
  //     userId: lid ?? 0,
  //     companyId: widget.companyId,
  //     selectedAnswers: selectedAnswers,
  //   );

  //   print("✅ Quiz submitted successfully!");
  //   print("Backend result: $result");

  //   setState(() {
  //     score = totalScore;
  //     submitted = true;

  //     // Handle both bool and string "true"/"false"
  //     if (result != null && result.containsKey('passed')) {
  //       final passedValue = result['passed'];
  //       passed = (passedValue == true || passedValue.toLowerCase() == 'true');
  //     } else {
  //       passed = false;
  //     }

  //     print("✅ Final parsed passed value: $passed (${passed.runtimeType})");
  //   });
  // }
void submitQuiz() async {
  int totalScore = 0;

  for (var q in questions) {
    final id = q['id'];
    final correct = q['ans'];
    final selected = selectedAnswers[id];

    if (selected != null && selected == correct) {
      totalScore += 1;
    }
  }

  final result = await submitQuizResults(
    
    userId: lid ?? 0,
    companyId: widget.companyId,
    selectedAnswers: selectedAnswers,
  );

  print("✅ Quiz submitted successfully!");
  print("Backend result: $result");

  bool passedResult = false;

  if (result != null && result.containsKey('passed')) {
    final passedValue = result['passed'];
    passedResult = (passedValue == true ||
        passedValue.toString().toLowerCase() == 'true');
  }

  setState(() {
    score = totalScore;
    submitted = true;
    passed = passedResult;
  });

  print("✅ Final parsed passed value: $passedResult (${passedResult.runtimeType})");
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz for Company ID: ${widget.companyId}"),
        backgroundColor: Colors.blueAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : questions.isEmpty
          ? const Center(child: Text("No questions found"))
          : Padding(
              padding: const EdgeInsets.all(12),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    for (var q in questions)
                      Card(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                q['question'] ?? '',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              for (var opt in [
                                'option1',
                                'option2',
                                'option3',
                                'ans',
                              ])
                                RadioListTile<String>(
                                  title: Text(q[opt] ?? ''),
                                  value: q[opt] ?? '',
                                  groupValue: selectedAnswers[q['id']],
                                  onChanged: submitted
                                      ? null
                                      : (value) {
                                          setState(() {
                                            selectedAnswers[q['id']] = value!;
                                          });
                                        },
                                ),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),

                    if (!submitted)
                      ElevatedButton.icon(
                        onPressed: selectedAnswers.length < questions.length
                            ? null
                            : submitQuiz,
                        icon: const Icon(Icons.check),
                        label: const Text("Submit Quiz"),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 15,
                          ),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                      ),

                    if (submitted) ...[
                      const SizedBox(height: 20),
                      Text(
                        "🎯 Your Score: $score / ${questions.length}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
],
                      if (passed == true) ...[
                        const SizedBox(height: 15),
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => VacancyPage(
                                  companyId: widget.companyId,
                                ), // ✅ pass here
                              ),
                            );
                          },
                          icon: const Icon(Icons.work_outline),
                          label: const Text("View Vacancy"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 15,
                            ),
                            textStyle: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    
                  ],
                ),
              ),
            ),
    );
  }
}
