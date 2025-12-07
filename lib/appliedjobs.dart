import 'package:carriera/api/appliedjobsapi.dart';
import 'package:flutter/material.dart';

class AppliedJobsPage extends StatefulWidget {
  const AppliedJobsPage({super.key});

  @override
  State<AppliedJobsPage> createState() => _AppliedJobsPageState();
}

class _AppliedJobsPageState extends State<AppliedJobsPage> {
  late Future<List<dynamic>> _appliedJobs;

  @override
  void initState() {
    super.initState();
    _appliedJobs = AppliedJobApi().fetchAppliedJobs();
  }

  IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'selected':
        return Icons.check_circle;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.hourglass_bottom;
    }
  }

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'selected':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "My Job Applications",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black87,
        centerTitle: true,
      ),
      body: Container(
         decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 126, 31, 31), Colors.pink],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: FutureBuilder<List<dynamic>>(
          future: _appliedJobs,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No job applications found"));
            }
        
            final jobs = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];
                final status = job['Status'] ?? 'Applied';
        
                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: getStatusColor(status).withOpacity(0.2),
                      child: Icon(getStatusIcon(status), color: getStatusColor(status)),
                    ),
                    title: Text(
                      job['job_role'] ?? "Job Role",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
               
                        Text("Experience: ${job['experience'] ?? '-'}"),
                        Text("Salary: ₹${job['salary'] ?? '-'}"),
                      ],
                    ),
                    trailing: Chip(
                      label: Text(
                        status,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      backgroundColor: getStatusColor(status),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
