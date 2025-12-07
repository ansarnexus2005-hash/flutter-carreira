import 'package:carriera/api/registerapi.dart';
import 'package:flutter/material.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    // Controllers to capture input values
    final TextEditingController nameController = TextEditingController();
    final TextEditingController dobController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController qualificationController = TextEditingController();
    final TextEditingController interestController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController usernameController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 8,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2575FC),
                      ),
                    ),
                    const SizedBox(height: 24),
                    buildTextField(nameController, "Name", Icons.person),
                    const SizedBox(height: 16),
                    buildTextField(dobController, "Date of Birth", Icons.calendar_today),
                    const SizedBox(height: 16),
                    buildTextField(emailController, "Email", Icons.email, keyboardType: TextInputType.emailAddress),
                    const SizedBox(height: 16),
                    buildTextField(qualificationController, "Qualification", Icons.school),
                    const SizedBox(height: 16),
                    buildTextField(interestController, "Area of Interest", Icons.interests),
                    const SizedBox(height: 16),
                    buildTextField(phoneController, "Phone Number", Icons.phone, keyboardType: TextInputType.phone),
                    const SizedBox(height: 16),
                    buildTextField(usernameController, "Username", Icons.account_circle),
                    const SizedBox(height: 16),
                    buildTextField(passwordController, "Password", Icons.lock, obscureText: true),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          backgroundColor: const Color(0xFF2575FC),
                        ),
                        onPressed: () {
                          if (nameController.text.isEmpty ||
                              dobController.text.isEmpty ||
                              emailController.text.isEmpty ||
                              usernameController.text.isEmpty ||
                              passwordController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Please fill in all required fields')),
                            );
                            return;
                          }

                          Map<String, dynamic> data = {
                            'Name': nameController.text,
                            'DOB': dobController.text,
                            'Email': emailController.text,
                            'Qualification': qualificationController.text,
                            'Area_Of_Interest': interestController.text,
                            'PhoneNo': phoneController.text,
                            'Username': usernameController.text,
                            'Password': passwordController.text,
                          };

                          registerApi(data, context);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text('Registration submitted for ${nameController.text}'),
                            ),
                          );
                        },
                        child: const Text(
                          "Register",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label,
      IconData icon,
      {bool obscureText = false, TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey.shade100,
      ),
    );
  }
}
