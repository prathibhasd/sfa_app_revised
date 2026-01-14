import 'package:flutter/material.dart';
import '../../../components/color.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool rememberMe = false;
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 Purple Curved Background
          Container(
            height: MediaQuery.of(context).size.height * 0.45,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.darkPurple, AppColors.lightPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
          ),

          /// 🔹 Page Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  /// Logo
                  Column(
                    children: const [
                      Icon(
                        Icons.local_hospital,
                        color: AppColors.white,
                        size: 42,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Pharmit",
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "MR Reporting System",
                        style: TextStyle(color: AppColors.grey, fontSize: 16),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// 🔹 White Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: Column(
                            children: [
                              Text(
                                "Welcome Back",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.black,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Sign in to continue",
                                style: TextStyle(color: AppColors.grey),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// User ID
                        _inputField(
                          icon: Icons.badge_outlined,
                          hint: "Enter your User ID",
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Your employee ID provided by admin",
                          style: TextStyle(fontSize: 12, color: AppColors.grey),
                        ),

                        const SizedBox(height: 16),

                        /// Password
                        _inputField(
                          icon: Icons.lock_outline,
                          hint: "Enter your Password",
                          suffix: IconButton(
                            icon: Icon(
                              obscure ? Icons.visibility_off : Icons.visibility,
                              color: AppColors.grey,
                            ),
                            onPressed: () {
                              setState(() => obscure = !obscure);
                            },
                          ),
                          obscure: obscure,
                        ),

                        const SizedBox(height: 14),

                        /// Remember + Forgot
                        Row(
                          children: [
                            Checkbox(
                              value: rememberMe,
                              onChanged: (v) {
                                setState(() => rememberMe = v!);
                              },
                              activeColor: AppColors.darkPurple,
                            ),
                            const Text(
                              "Remember me",
                              style: TextStyle(color: AppColors.black),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                "Forgot Password?",
                                style: TextStyle(color: AppColors.darkPurple),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        /// Login Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.darkPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {},
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        /// Support
                        Center(
                          child: Text.rich(
                            TextSpan(
                              text: "Need help? ",
                              style: const TextStyle(color: AppColors.grey),
                              children: [
                                TextSpan(
                                  text: "Contact Support",
                                  style: const TextStyle(
                                    color: AppColors.darkPurple,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// Signup
                  Text.rich(
                    TextSpan(
                      text: "Don't have an account? ",
                      style: const TextStyle(color: AppColors.grey),
                      children: const [
                        TextSpan(
                          text: "Sign up",
                          style: TextStyle(
                            color: AppColors.darkPurple,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Text("v2.1.0", style: TextStyle(color: AppColors.grey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required IconData icon,
    required String hint,
    Widget? suffix,
    bool obscure = false,
  }) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: AppColors.grey),
        suffixIcon: suffix,
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.hintText),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.darkPurple),
        ),
      ),
    );
  }
}
