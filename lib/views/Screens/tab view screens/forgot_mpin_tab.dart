import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/footer.dart';
import '/components/primary_button.dart';
import '/components/app_text_styles.dart';
import '/components/footer_tab.dart';
import 'otp_verify_screen_tab.dart';
//import 'dashboard_screen.dart';

class ForgotMpinScreen extends StatefulWidget {
  const ForgotMpinScreen({super.key});

  @override
  State<ForgotMpinScreen> createState() => _ForgotMpinScreenState();
}

class _ForgotMpinScreenState extends State<ForgotMpinScreen> {
  final TextEditingController mobileController = TextEditingController();
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final _formKey = GlobalKey<FormState>();
  final List<FocusNode> otpFocusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    mobileController.dispose();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in otpFocusNodes) {
      f.dispose();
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
                child: Center(
                  // 🔥 THIS IS THE FIX
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center, // important
                    children: [
                      _buildForgotMpinCard(context),
                      const SizedBox(height: 40),
                      Text(
                        "Remember your MPIN? Login",
                        style: AppTextStyles.resendOtp,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      const TabFooter(),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /* Expanded(
            flex: 55,
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildForgotMpinCard(context),
                    const SizedBox(height: 40),
                    Text("Remember your MPIN? Login", style: AppTextStyles.resendOtp),
                    const SizedBox(height: 12),
                    // Tab-specific footer (centered to match the "Remember your MPIN? Login" text)
                    const TabFooter(),
                  ],
                ),
              ),
            ),
          ),*/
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

  // Forgot MPIN Card
  Widget _buildForgotMpinCard(BuildContext context) {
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
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.arrow_back),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Forgot MPIN?",
                    style: AppTextStyles.screenTitle,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              "Verify your mobile number to reset MPIN",
              style: AppTextStyles.helperText,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            const Text("Mobile Number", style: AppTextStyles.sectionLabel),
            const SizedBox(height: 8),
            _buildMobileTextField(),
            const SizedBox(height: 24),
            const Text("Enter OTP", style: AppTextStyles.sectionLabel),
            const SizedBox(height: 10),
            _buildOtpRow(),
            const SizedBox(height: 12),
            const Text(
              "OTP sent to your registered mobile",
              style: AppTextStyles.helperText,
            ),
            const SizedBox(height: 6),
            Text.rich(
              TextSpan(
                text: "Resend OTP ",
                style: AppTextStyles.resendOtp,
                children: [
                  TextSpan(text: "00:30", style: AppTextStyles.otpTimer),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: PrimaryButton(
                title: "Verify & Continue",
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).push(
                    MaterialPageRoute(
                      builder: (context) => const OtpVerifyScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Mobile TextField
  Widget _buildMobileTextField() {
    return TextFormField(
      controller: mobileController,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.call),
              const SizedBox(width: 6),
              Text(
                '+91',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                height: 20,
                width: 1,
                color: Colors.grey,
                margin: const EdgeInsets.symmetric(horizontal: 6),
              ),
            ],
          ),
        ),
        hintText: "Enter mobile number",
        counterText: "",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter mobile number';
        }
        if (value.length != 10) {
          return 'Mobile number must be 10 digits';
        }
        if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(value)) {
          return 'Please enter a valid Indian mobile number';
        }
        return null;
      },
    );
  }

  // OTP Row
  Widget _buildOtpRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (index) => _buildOtpBox(index)),
    );
  }

  // OTP Box
  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 44,
      height: 50,
      child: Stack(
        children: [
          if (otpControllers[index].text.isEmpty)
            Positioned(
              bottom: -2,
              left: 0,
              right: 0,
              child: Text(
                '-',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w300,
                  color: Colors.grey.shade400,
                ),
              ),
            ),
          TextField(
            controller: otpControllers[index],
            focusNode: otpFocusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              counterText: "",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onChanged: (value) {
              setState(() {});
              if (value.length == 1 && index < 5) {
                otpFocusNodes[index + 1].requestFocus();
              } else if (value.isEmpty && index > 0) {
                otpFocusNodes[index - 1].requestFocus();
              }
            },
          ),
        ],
      ),
    );
  }
}
