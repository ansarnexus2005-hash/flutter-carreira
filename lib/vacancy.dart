import 'package:carriera/api/applyjobapi.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:carriera/api/registerapi.dart'; // your baseurl file

class VacancyPage extends StatefulWidget {
  final int companyId; // ✅ get company ID from QuizPage

  const VacancyPage({super.key, required this.companyId});

  @override
  State<VacancyPage> createState() => _VacancyPageState();
}

class _VacancyPageState extends State<VacancyPage> {
  List vacancies = [];
  bool isLoading = true;
  List<int> appliedJobs = []; 

  @override
  void initState() {
    super.initState();
    fetchVacancies(); // ✅ call the fetching function when page opens
  }

  Future<void> fetchVacancies() async {
    try {
      final dio = Dio();
      // ✅ Fetch vacancies corresponding to the company ID
      final response = await dio.get('$baseurl/vacancies/api/${widget.companyId}/');

      if (response.statusCode == 200) {
        print(response);
        setState(() {
          vacancies = response.data;
          isLoading = false;
        });
        print("✅ Vacancies fetched successfully for company ID: ${widget.companyId}");
      } else {
        print('⚠️ Failed to fetch vacancies: ${response.statusCode}');
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('❌ Error fetching vacancies: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Available Vacancies (Company ID: ${widget.companyId})'),
        backgroundColor: Colors.blueAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : vacancies.isEmpty
              ? const Center(child: Text('No vacancies available'))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: vacancies.length,
                  itemBuilder: (context, index) {
                    final job = vacancies[index];
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              job['Job_Role'] ?? 'Unknown Role',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              job['Description'] ?? 'No description provided',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.work, color: Colors.blueGrey),
                                const SizedBox(width: 6),
                                Text(
                                  "Experience: ${job['Experience'] ?? 'N/A'}",
                                  style: const TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.currency_rupee, color: Colors.green),
                                const SizedBox(width: 6),
                                Text(
                                  "Salary: ${job['Salary'] ?? 'N/A'}",
                                  style: const TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                          Align(
  alignment: Alignment.centerRight,
  child: ElevatedButton.icon(
    onPressed: appliedJobs.contains(job['id'])
        ? null // disable if already applied
        : () async {
            final jobId = job['id'];
            print("📝 Apply clicked for JobID: $jobId");

            final message = await applyJob(jobId);

            if (message.contains("already applied")) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("You have already applied for this job"),
                  backgroundColor: Colors.orange,
                ),
              );
              setState(() {
                appliedJobs.add(jobId);
              });
            } else if (message.contains("success") || message.contains("Applied")) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Job application successful!"),
                  backgroundColor: Colors.green,
                ),
              );
              setState(() {
                appliedJobs.add(jobId);
              });
            }
          },
    icon: const Icon(Icons.send),
    label: Text(
      appliedJobs.contains(job['id']) ? 'Applied' : 'Apply Now',
    ),
    style: ElevatedButton.styleFrom(
      backgroundColor:
          appliedJobs.contains(job['id']) ? Colors.grey : Colors.blue,
    ),
  ),
),

                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
