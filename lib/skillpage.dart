// import 'package:carriera/api/loginapi.dart';
// import 'package:carriera/api/registerapi.dart' hide dio;
// import 'package:carriera/companys.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:google_generative_ai/google_generative_ai.dart';

// class SkillDisplayPage extends StatefulWidget {
//   final List<String> skills;
//   const SkillDisplayPage({required this.skills, super.key});

//   @override
//   State<SkillDisplayPage> createState() => _SkillDisplayPageState();
// }

// class _SkillDisplayPageState extends State<SkillDisplayPage> {
//   final String apiKey = "AIzaSyAg9RyeOTO6G7BF0skfcKVZsr25qVRBSWg"; // Replace with your key
//   String? careerSuggestions;
//   bool loading = false;


//  Future<void> saveSuggestion(String prompt, String responseText) async {
//     try {
//       final data = {
//         "prompt": prompt,
//         "response": responseText,
//         "lid":lid
//       };

//      final res = await dio.post(
//   "$baseurl/save-suggestion/",
//   data: data,
// );
//       if (res.statusCode == 200 || res.statusCode == 201) {
//         print("✅ Suggestion saved to database");
//       } else {
//         print("⚠️ Save suggestion returned status ${res.statusCode}");
//       }
//     } catch (e) {
//       print("❌ Error saving suggestion: $e");
//     }
//   }

// Future<void> getCareerSuggestions() async {
//   print("🚀 Starting Gemini API call...");
//   setState(() {
//     loading = true;
//   });

//   try {
//     final model = GenerativeModel(
// model: 'gemini-1.5-flash',

//       apiKey: apiKey,
//     );

//     final prompt =
//         "Based on these skills: ${widget.skills.join(', ')}, suggest suitable career paths for a student. "
//         "Give the response in a clear bullet point list.";

//     print("📦 Prompt: $prompt");

//     final response = await model.generateContent([Content.text(prompt)]);
//     print("✅ Raw Gemini response: ${response.text}");
//     print('***************************');

//     final geminiText =
//         response.text ?? "⚠️ No suggestions received from Gemini API.";

//     setState(() {
//       careerSuggestions = geminiText;
//     });

//     // ---------------- SAVE TO DATABASE ----------------
//     await saveSuggestion(prompt, geminiText);
//     print("💾 Saved to DB successfully");

//   } catch (e, stack) {
//     print("❌ Exception occurred: $e");
//     print(stack);
//     setState(() {
//       careerSuggestions = "Error fetching suggestions: $e";
//     });
//   }

//   setState(() {
//     loading = false;
//   });

//   print("🏁 Gemini API call finished.");
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
      
//       appBar: AppBar(title: const Text("Extracted Skills")),
//       body: Container(
//         height: double.infinity,
//         width: double.infinity,
//          padding: const EdgeInsets.all(16),
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color.fromARGB(255, 167, 243, 227), Colors.pink],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Padding(
          
//           padding: const EdgeInsets.all(16),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Wrap(
//                   spacing: 8,
//                   runSpacing: 8,
//                   children: widget.skills
//                       .map((skill) => Chip(label: Text(skill)))
//                       .toList(),
//                 ),
//                 const SizedBox(height: 20),
//               ElevatedButton.icon(
//           onPressed: () {
//             print("🟢 BUTTON CLICKED"); // 👈 add this line
//             getCareerSuggestions();
//           },
//           icon: const Icon(Icons.search),
//           label: const Text("Get Career Suggestions"),
//         ),
        
//                 const SizedBox(height: 20),
        
//                 if (loading)
//                   const Center(child: CircularProgressIndicator()),
        
//                 if (!loading && careerSuggestions != null) ...[
//                   const Text(
//                     "Career Suggestions:",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     careerSuggestions!,
//                     style: const TextStyle(fontSize: 16),
//                   ),
//                   const SizedBox(height: 30),
//                   Center(
//                     child: ElevatedButton(
//                       onPressed: () 
//                       {
//                         // Navigate to quiz page
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => CompanysPage(),
//                           ),
//                         );
//                       },
//                       child: const Text("Search Comapanys"),
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:carriera/api/loginapi.dart';
import 'package:carriera/api/registerapi.dart' hide dio;
import 'package:carriera/companys.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SkillDisplayPage extends StatefulWidget {
  final List<String> skills;
  const SkillDisplayPage({required this.skills, super.key});

  @override
  State<SkillDisplayPage> createState() => _SkillDisplayPageState();
}

class _SkillDisplayPageState extends State<SkillDisplayPage> {
  // Using OpenRouter API (free alternative)
  final String openRouterApiKey = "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";
  String? careerSuggestions;
  bool loading = false;

  Future<void> saveSuggestion(String prompt, String responseText) async {
    try {
      final data = {
        "prompt": prompt,
        "response": responseText,
        "lid": lid,
      };

      final res = await dio.post(
        "$baseurl/save-suggestion/",
        data: data,
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        print("✅ Suggestion saved to database");
      } else {
        print("⚠️ Save suggestion returned status ${res.statusCode}");
      }
    } catch (e) {
      print("❌ Error saving suggestion: $e");
    }
  }

  Future<void> getCareerSuggestions() async {
    print("🚀 Starting AI API call...");
    setState(() {
      loading = true;
      careerSuggestions = null;
    });

    try {
      // Using OpenRouter API (free)
      final url = Uri.parse('https://openrouter.ai/api/v1/chat/completions');
      
      final headers = {
        'Authorization': 'Bearer $openRouterApiKey',
        'Content-Type': 'application/json',
        'HTTP-Referer': 'https://your-app.com', // Optional but good practice
        'X-Title': 'Career Advisor App',
      };
      
      final prompt =
          "Based on these skills: ${widget.skills.join(', ')}, suggest 5-7 suitable career paths for a student. Format the response as clear bullet points with brief explanations.";
      
      final body = {
        "model": "google/gemini-2.0-flash-exp:free", // Free model
        "messages": [
          {
            "role": "user",
            "content": prompt
          }
        ],
        "max_tokens": 500,
      };

      print("📦 Prompt: $prompt");
      
      final response = await http.post(
        url,
        headers: headers,
        body: json.encode(body),
      );

      print("📡 Response status: ${response.statusCode}");
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final text = data['choices'][0]['message']['content'];
        
        print("✅ AI response received");
        
        setState(() {
          careerSuggestions = text;
        });

        await saveSuggestion(prompt, text);
        print("💾 Saved to DB successfully");
      } else {
        print("❌ API Error: ${response.body}");
        // Use fallback if API fails
        useFallbackSuggestions();
      }
      
    } catch (e, stack) {
      print("❌ Exception: $e");
      print(stack);
      // Use fallback on error
      useFallbackSuggestions();
    } finally {
      setState(() {
        loading = false;
      });
      print("🏁 AI API call finished.");
    }
  }

  void useFallbackSuggestions() {
    print("📝 Using fallback suggestions");
    
    // Smart fallback based on skills
    final suggestions = <String>[];
    final skills = widget.skills.map((s) => s.toLowerCase()).toList();
    
    // Analyze skills and provide relevant suggestions
    if (skills.contains('python')) {
      suggestions.add('• **Python Developer** - Backend development, data analysis, automation scripts, and AI/ML projects');
    }
    if (skills.any((s) => s.contains('html') || s.contains('css'))) {
      suggestions.add('• **Frontend Developer** - Creating user interfaces, responsive websites, and web applications');
    }
    if (skills.contains('rest')) {
      suggestions.add('• **API Developer** - Designing, building, and maintaining RESTful APIs for web services');
    }
    if (skills.any((s) => s.contains('git') || s.contains('github'))) {
      suggestions.add('• **DevOps Engineer** - Version control, continuous integration/deployment, and collaboration workflows');
    }
    
    // Add general tech careers
    suggestions.addAll([
      '• **Full Stack Developer** - Complete web development (both frontend and backend)',
      '• **Software Engineer** - General software development across various domains',
      '• **Technical Consultant** - Advising businesses on technology solutions and implementations',
      '• **Quality Assurance Engineer** - Testing software applications and ensuring quality'
    ]);
    
    final skillSummary = widget.skills.join(', ');
    
    setState(() {
      careerSuggestions = """
**🎯 Career Paths Based on Your Skills:**
${suggestions.join('\n')}

**📈 Your Skills Analysis:**
You have a strong foundation in: $skillSummary

**🚀 Recommended Next Steps:**
1. **Build Projects** - Create a portfolio showcasing your skills
2. **Learn JavaScript** - Essential for web development roles
3. **Explore Frameworks** - Try Django/Flask (Python) or React (JavaScript)
4. **Contribute to GitHub** - Showcase your collaboration skills
5. **Practice Algorithms** - Prepare for technical interviews

**💡 Pro Tip:** Consider internships or freelance projects to gain practical experience while studying.

*Note: These are general suggestions. For personalized AI recommendations, ensure you have a valid API key configured.*
""";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Career Suggestions"),
        backgroundColor: Colors.blueAccent,
        elevation: 4,
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFFCE4EC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "🎯 Your Skills:",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: widget.skills
                              .map((skill) => Chip(
                                    label: Text(
                                      skill,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    backgroundColor: Colors.blue[50],
                                    elevation: 2,
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                Center(
                  child: ElevatedButton.icon(
                    onPressed: loading ? null : getCareerSuggestions,
                    icon: const Icon(Icons.auto_awesome, size: 20),
                    label: const Text(
                      "Get AI Career Suggestions",
                      style: TextStyle(fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                if (loading)
                  Center(
                    child: Column(
                      children: [
                        const CircularProgressIndicator(
                          color: Colors.blueAccent,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Analyzing your skills...",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                
                if (!loading && careerSuggestions != null) ...[
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.psychology,
                                color: Colors.purpleAccent,
                                size: 24,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Career Recommendations",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            careerSuggestions!,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.6,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CompanysPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.business, size: 20),
                      label: const Text(
                        "Explore Companies Hiring These Skills",
                        style: TextStyle(fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}