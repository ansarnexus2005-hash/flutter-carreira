import 'package:carriera/api/resumeupload.dart';
import 'package:carriera/api/uploadresumeapi.dart';

import 'package:carriera/appliedjobs.dart';
import 'package:carriera/certificateupload.dart';

import 'package:carriera/login.dart';

import 'package:carriera/profileviewpage.dart';
import 'package:carriera/skillpage.dart';
import 'package:carriera/viewcourse.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: const Color.fromARGB(255, 218, 203, 6),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
             Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );

          }, icon: Icon(Icons.logout))
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color.fromARGB(255, 126, 31, 31), Colors.pink],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Text(
                  'Carriera Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.black87),
              title: const Text("Profile"),
              onTap: () {
                Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileView()
      ),
    );
              },
            ),
              ListTile(
              leading: const Icon(Icons.person, color: Colors.black87),
              title: const Text("Upload Resume"),
              onTap: () {
                Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UploadResume()
      ),
    );
              },
            ),
           
            
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {
                   Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );

              },
            ),
            
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 126, 31, 31), Colors.pink],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
           buildDashboardItem(
  context,
  icon: Icons.upload_file,
  label: "Get CarrierPath",
  iconColor: const Color.fromARGB(204, 255, 153, 0),
  cardColor: Colors.orange.shade50,
  onTap: () async {
    List<String> skills = await uploadResume(context);

    if (skills.isNotEmpty) {
      // Navigate to a page showing the skills or call Gemini API for career suggestions
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SkillDisplayPage(skills: skills),
        ),
      );
    }
  },
),
          buildDashboardItem(
  context,
  icon: Icons.book,
  label: "Courses",
  iconColor: const Color.fromARGB(255, 11, 163, 16),
  cardColor: Colors.green.shade50,
  onTap: () {
    // ✅ Correct type: List<Map<String, dynamic>>
   

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ViewCoursePage(),
      ),
    );
  },
),

           buildDashboardItem(
  context,
  icon: Icons.work,
  label: "Job Status",
  iconColor: const Color.fromARGB(255, 11, 163, 16),
  cardColor: Colors.green.shade50,
  onTap: () async {
    // ✅ Correct type: List<Map<String, dynamic>>
    

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppliedJobsPage()
      ),
    );
  },
),
            buildDashboardItem(
              context,
             icon: Icons.upload_file,
              label: "Certificates",
              iconColor: const Color.fromARGB(255, 30, 27, 218),
              cardColor: Colors.purple.shade50,
              onTap: () {
                 Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UploadCertificate()
      ),
    );
              },
            ),
              
           
          ],
        ),
      ),
    );
  }

  Widget buildDashboardItem(BuildContext context,
      {required IconData icon,
      required String label,
      required Color iconColor,
      required Color cardColor,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: iconColor),
            const SizedBox(height: 16),
            Text(
              label,
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: iconColor),
            ),
          ],
        ),
      ),
    );
  }
}
