import 'package:carriera/api/getprfileapi.dart';
import 'package:flutter/material.dart';


class ProfileView extends StatefulWidget {
 
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    final data = await getUserProfile();
    setState(() {
      userData = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : userData == null
              ? const Center(child: Text("Failed to load profile"))
              : CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      expandedHeight: 220,
                      floating: false,
                      pinned: true,
                      backgroundColor: const Color.fromARGB(255, 17, 142, 151),
                      flexibleSpace: FlexibleSpaceBar(
                        title: const Text(
                          "My Profile",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        background: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color.fromARGB(255, 126, 31, 31), Colors.pink],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Center(
                            child: CircleAvatar(
                              radius: 55,
                              backgroundColor: Colors.white,
                              child: const Icon(
                                Icons.person,
                                size: 70,
                                color: Colors.redAccent,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                userData!['Name'] ?? "No Name",
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Center(
                              child: Text(
                                userData!['Email'] ?? "No Email",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Divider(),
                            const SizedBox(height: 10),

                            // Information cards
                            buildInfoCard(Icons.calendar_today, "Date of Birth", userData!['DOB']),
                            buildInfoCard(Icons.school, "Qualification", userData!['Qualification']),
                            buildInfoCard(Icons.work_outline, "Area of Interest", userData!['Area_Of_Interest']),
                            buildInfoCard(Icons.phone, "Phone Number", userData!['PhoneNo']),

                           
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }

  Widget buildInfoCard(IconData icon, String title, String? value) {
    return Card(
      elevation: 3,
      shadowColor: Colors.redAccent.withOpacity(0.3),
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.redAccent.shade100,
          child: Icon(icon, color: Colors.redAccent),
        ),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(value ?? 'N/A',
            style: const TextStyle(fontSize: 15, color: Colors.black87)),
      ),
    );
  }
}
