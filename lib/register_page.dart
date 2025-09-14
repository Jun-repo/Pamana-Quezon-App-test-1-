// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:pamana_quezon/slide_page_route.dart';
import 'package:pamana_quezon/terms_page.dart';
import 'package:pamana_quezon/otp_verification_page.dart';
import 'package:email_otp/email_otp.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool agreeTerms = false;
  bool obscurePassword = true;
  bool isSendingOTP = false;

  final supabase = Supabase.instance.client;

  Future<void> _sendOTPAndNavigate() async {
    if (!agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You must agree to the terms")),
      );
      return;
    }

    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final name = nameController.text.trim();

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        !email.contains("@")) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields correctly")),
      );
      return;
    }

    // Check if email already exists
    final existingUser = await supabase
        .from('users')
        .select('email')
        .eq('email', email)
        .maybeSingle();

    if (existingUser != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Email already registered")));
      return;
    }

    setState(() {
      isSendingOTP = true;
    });

    try {
      // Send OTP
      final success = await EmailOTP.sendOTP(email: email);

      if (success) {
        // Navigate to OTP verification page
        Navigator.of(context).push(
          SlidePageRoute(
            page: OTPVerificationPage(
              email: email,
              name: name,
              password: password,
            ),
            transitionType: TransitionType.slideFromRight,
          ),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("❌ Failed to send OTP")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
    } finally {
      setState(() {
        isSendingOTP = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(width * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Create Account",
              style: TextStyle(
                fontSize: width * 0.07,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: height * 0.006),
            Text(
              "Fill your information below or register with your social account.",
              style: TextStyle(color: Colors.black54, fontSize: width * 0.035),
            ),
            SizedBox(height: height * 0.02),

            // Name Field
            Text(
              "Name",
              style: TextStyle(
                fontSize: width * 0.04,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: height * 0.005),
            TextField(
              controller: nameController,
              style: TextStyle(fontSize: width * 0.04),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                hintText: "Ex. John Doe",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 124, 75, 75),
                    width: 1.5,
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.025),

            // Email Field
            Text(
              "Email",
              style: TextStyle(
                fontSize: width * 0.04,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: height * 0.005),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              style: TextStyle(fontSize: width * 0.04),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                hintText: "example@gmail.com",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 124, 75, 75),
                    width: 1.5,
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.025),

            // Password Field
            Text(
              "Password",
              style: TextStyle(
                fontSize: width * 0.04,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: height * 0.005),
            TextField(
              controller: passwordController,
              obscureText: obscurePassword,
              style: TextStyle(fontSize: width * 0.04),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                hintText: "Enter your password",
                suffixIcon: IconButton(
                  icon: Icon(
                    obscurePassword ? Icons.visibility_off : Icons.visibility,
                    size: width * 0.05,
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 124, 75, 75),
                    width: 1.5,
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.002),

            // Terms and Conditions
            Row(
              children: [
                Checkbox(
                  checkColor: Colors.white,
                  activeColor: const Color.fromARGB(255, 72, 41, 41),
                  value: agreeTerms,
                  onChanged: (val) {
                    setState(() {
                      agreeTerms = val ?? false;
                    });
                  },
                ),
                const Text(
                  "Agree with ",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      SlidePageRoute(
                        page: TermsPage(
                          url:
                              "https://doc-hosting.flycricket.io/pamana-quezon/0a213cf0-ee95-4b54-8001-418cce226399/terms",
                        ),
                        transitionType: TransitionType.slideFromRight,
                      ),
                    );
                  },
                  child: const Text(
                    "Terms & Condition",
                    style: TextStyle(
                      color: Color.fromARGB(255, 124, 75, 75),
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.08),

            // Sign Up Button
            SizedBox(
              width: double.infinity,
              height: height * 0.06,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 72, 41, 41),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: isSendingOTP ? null : _sendOTPAndNavigate,
                child: isSendingOTP
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        "Send Verification Code",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),

            SizedBox(height: height * 0.04),

            // Already have account
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(fontSize: width * 0.035),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "Sign In",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 124, 75, 75),
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.035,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: height * 0.05),
          ],
        ),
      ),
    );
  }
}
