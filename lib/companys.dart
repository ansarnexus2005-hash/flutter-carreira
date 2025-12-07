import 'package:carriera/api/getcompanysapi.dart';
import 'package:carriera/quizpage.dart';
import 'package:flutter/material.dart';
// adjust import to match your file name

class CompanysPage extends StatefulWidget {
  const CompanysPage({super.key});

  @override
  State<CompanysPage> createState() => _CompanysPageState();
}

class _CompanysPageState extends State<CompanysPage> {
  List companies = [];
  bool isLoading = true;
  
  get child => null;

  @override
  void initState() {
    super.initState();
    getCompanyList();
  }

  Future<void> getCompanyList() async {
    try {
      final response = await Fetchcompanylist(); // 👈 calling your function
      setState(() {
        companies = response.data;
        isLoading = false;
      });
    } catch (e) {
      print("❌ Error: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Company List")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : companies.isEmpty
              ? const Center(child: Text("No companies found"))
              : ListView.builder(
                  itemCount: companies.length,
                  itemBuilder: (context, index) {
                    final company = companies[index];
                    return Card(
                      margin: const EdgeInsets.all(10),
                      elevation: 3,
                      child: ListTile(
                        leading: const Icon(Icons.business, color: Colors.blue),
                        title: Text(company['Name'] ?? 'N/A'),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Email: ${company['Email'] ?? 'N/A'}'),
                            Text('Address: ${company['Address'] ?? 'N/A'}'),
                            Text('Phone: ${company['PhoneNo'] ?? 'N/A'}'),
                            SizedBox(height: 20,),
                           ElevatedButton(
  onPressed: () {
    int companyId = company['id']; // 👈 get id from company object
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizPage(companyId: companyId),
      ),
    );
  },
  child: const Text('Attend Quiz'),
)]),
                          
                        ),
                      
                    );
                  },
                ),
    );
  }
}
