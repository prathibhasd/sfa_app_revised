import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/footer.dart';
import '/components/primary_button.dart';
import '/components/app_text_styles.dart';
import 'dashboard_screen.dart';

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
      bottomNavigationBar: const AppFooter(),
      body: Stack(
        children: [
          _buildHeaderBackground(context),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  _buildHeaderSection(),
                  const SizedBox(height: 28),
                  _buildForgotMpinCard(context),
                  const SizedBox(height: 70),
                  Text(
                    "Remember your MPIN? Login",
                    style: AppTextStyles.resendOtp,
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Header Background with Gradient
  Widget _buildHeaderBackground(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.42,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Clipped Gradient Background
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.darkPurple, AppColors.darkPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),

          // TOP-RIGHT Decorative Rectangles
          _buildBgRect(
            top: -40,
            right: -30,
            width: 160,
            height: 100,
            rotate: 0.12,
          ),
          _buildBgRect(
            top: 20,
            right: -70,
            width: 120,
            height: 80,
            rotate: -0.08,
          ),
          _buildBgRect(top: 90, right: -40, width: 140, height: 90),

          // BOTTOM-LEFT Decorative Rectangles (Sweeping Upward)
          _buildBgRect(
            top: 150,
            left: -85,
            width: 200,
            height: 130,
            rotate: -0.18,
            borderOpacity: 0.08,
          ),
          _buildBgRect(
            top: 200,
            left: -55,
            width: 150,
            height: 100,
            rotate: -0.10,
            borderOpacity: 0.08,
          ),
          _buildBgRect(
            top: 255,
            left: -25,
            width: 170,
            height: 110,
            rotate: -0.04,
            borderOpacity: 0.08,
          ),
        ],
      ),
    );
  }

  // Decorative Background Rectangle
  Widget _buildBgRect({
    double? top,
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

  // Header Section
  Widget _buildHeaderSection() {
    return Column(
      children: [
        Image.asset(
          'assets/images/onlyLogo_White.png',
          height: 40, // adjust to match design
        ),
        //Icon(Icons.medical_services, size: 44, color: Colors.white),
        SizedBox(height: 8),
        Text("Pharmit", style: AppTextStyles.appTitle),
        SizedBox(height: 4),
        Text("MR Reporting System", style: AppTextStyles.appSubtitle),
      ],
    );
  }

  // Forgot MPIN Card
  Widget _buildForgotMpinCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
        // ← Add Form widget here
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
                    textAlign: TextAlign.center, // Center align the text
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
            const SizedBox(height: 20),
            const Text("Mobile Number", style: AppTextStyles.sectionLabel),
            const SizedBox(height: 8),
            _buildMobileTextField(),
            const SizedBox(height: 20),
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
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: PrimaryButton(
                title: "Verify & Continue",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // ← Validate here
                    // Validation passed
                    print('Valid mobile: ${mobileController.text}');
                    // Proceed with your logic
                  } else {
                    // Validation failed - error will show automatically
                    print('Validation failed');
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardScreen(),
                      ),
                    );
                  }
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
        counterText: "", // Hide the character counter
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
          // Dash symbol positioned lower (shows when empty)
          if (otpControllers[index].text.isEmpty)
            Positioned(
              bottom: -2, // Adjust this value to move dash up/down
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
          // TextField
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
              setState(() {}); // Rebuild to show/hide dash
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
