import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/footer.dart';
import '/components/user_id_text_field.dart';
import '/components/primary_button.dart';
import '/components/app_text_styles.dart';
//import 'set_mpin_screen.dart';
import 'mpin_login_screen_tab.dart';

class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({super.key});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  final TextEditingController _userIdController = TextEditingController();
  final TextEditingController userIdController = TextEditingController();

  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _otpFocusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );

  @override
  void dispose() {
    _userIdController.dispose();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _otpFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      body: Row(
        children: [
          // Left Side - Header Background with Logo
          Expanded(flex: 45, child: _buildLeftHeaderSection()),
          // Right Side - Form Content
          Expanded(
            flex: 55,
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 40,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _OtpCard(
                      userIdController: _userIdController,
                      otpControllers: _otpControllers,
                      otpFocusNodes: _otpFocusNodes,
                    ),
                    const SizedBox(height: 20),
                    const AppFooter(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Left Header Section with Purple Background
  Widget _buildLeftHeaderSection() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.darkPurple, AppColors.darkPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Decorative Rectangles
          _buildBgRect(
            top: -40,
            right: -30,
            width: 160,
            height: 100,
            rotate: 0.12,
          ),
          _buildBgRect(
            top: 60,
            right: -70,
            width: 120,
            height: 80,
            rotate: -0.08,
          ),
          _buildBgRect(top: 140, right: -40, width: 140, height: 90),
          _buildBgRect(
            bottom: 200,
            left: -85,
            width: 200,
            height: 130,
            rotate: -0.18,
            borderOpacity: 0.08,
          ),
          _buildBgRect(
            bottom: 120,
            left: -55,
            width: 150,
            height: 100,
            rotate: -0.10,
            borderOpacity: 0.08,
          ),
          _buildBgRect(
            bottom: 50,
            left: -25,
            width: 170,
            height: 110,
            rotate: -0.04,
            borderOpacity: 0.08,
          ),
          // Centered Logo and Text
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/onlyLogo_White.png', height: 60),
                const SizedBox(height: 16),
                Text("Pharmit", style: AppTextStyles.appTitle),
                const SizedBox(height: 8),
                Text("MR Reporting System", style: AppTextStyles.appSubtitle),
                const SizedBox(height: 12),
                Text(
                  "Secure access to your business insights",
                  style: AppTextStyles.helperText.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Decorative Background Rectangle
  Widget _buildBgRect({
    double? top,
    double? bottom,
    double? left,
    double? right,
    double width = 120,
    double height = 80,
    double rotate = 0,
    Color? fillColor,
    double borderOpacity = 0.08,
    double borderWidth = 1,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Transform.rotate(
        angle: rotate,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: fillColor ?? Colors.transparent,
            border: Border.all(
              color: Colors.white.withOpacity(borderOpacity),
              width: borderWidth,
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpCard extends StatelessWidget {
  final TextEditingController userIdController;
  final List<TextEditingController> otpControllers;
  final List<FocusNode> otpFocusNodes;

  const _OtpCard({
    required this.userIdController,
    required this.otpControllers,
    required this.otpFocusNodes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 480),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Column(
              children: [
                Text("Verify Your Identity", style: AppTextStyles.screenTitle),
                SizedBox(height: 6),
                Text(
                  "Enter your User ID to receive OTP",
                  style: AppTextStyles.helperText,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          UserIdTextField(controller: userIdController),

          const SizedBox(height: 24),

          Text("Enter OTP", style: AppTextStyles.sectionLabel),

          const SizedBox(height: 10),

          // OTP Input Boxes
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              6,
              (index) => _OtpBox(
                controller: otpControllers[index],
                focusNode: otpFocusNodes[index],
                onChanged: (value) {
                  if (value.length == 1 && index < 5) {
                    otpFocusNodes[index + 1].requestFocus();
                  } else if (value.isEmpty && index > 0) {
                    otpFocusNodes[index - 1].requestFocus();
                  }
                },
              ),
            ),
          ),

          const SizedBox(height: 12),

          // OTP Info Text
          Text(
            "OTP sent to your registered mobile number",
            style: AppTextStyles.helperText,
          ),

          const SizedBox(height: 6),

          // Resend OTP Timer
          Text.rich(
            TextSpan(
              text: 'Resend OTP ',
              style: AppTextStyles.resendOtp,
              children: [
                TextSpan(text: '00:30', style: AppTextStyles.otpTimer),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Verify Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: PrimaryButton(
              title: "Verify OTP",
              onPressed: () {
                String userId = userIdController.text;
                String otp = otpControllers.map((c) => c.text).join();

                print("User ID: $userId, OTP: $otp");

                // Navigate to Set MPIN screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MpinLoginScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Individual OTP Input Box
class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String>? onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 50,
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          counterText: "",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.darkPurple, width: 2),
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }
}
