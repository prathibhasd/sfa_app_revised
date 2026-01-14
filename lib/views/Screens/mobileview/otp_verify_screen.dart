/*import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/footer.dart';
import '/components/user_id_text_field.dart';
import '/components/primary_button.dart';
import '/components/app_text_styles.dart';
import 'set_mpin_screen.dart';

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
      bottomNavigationBar: const AppFooter(),
      body: Stack(
        children: [
          _HeaderBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = constraints.maxHeight;

                // Base design height (your current layout fits well around this)
                const designHeight = 750;

                final scale = screenHeight < designHeight
                    ? screenHeight / designHeight
                    : 1.0;

                return Transform.scale(
                  scale: scale,
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 30),
                        const _HeaderSection(),
                        const SizedBox(height: 32),
                        _OtpCard(
                          userIdController: _userIdController,
                          otpControllers: _otpControllers,
                          otpFocusNodes: _otpFocusNodes,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          /* SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  const _HeaderSection(),

                  const SizedBox(height: 32),

                  _OtpCard(
                    userIdController: _userIdController,
                    otpControllers: _otpControllers,
                    otpFocusNodes: _otpFocusNodes,
                  ),

                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),*/
        ],
      ),
    );
  }
}

// 🎨 Stateless Widget: Header Background with Gradient
class _HeaderBackground extends StatelessWidget {
  const _HeaderBackground();

  @override
  Widget build(BuildContext context) {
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

          // 🔹 TOP-RIGHT Decorative Rectangles
          _bgRect(top: -40, right: -30, width: 160, height: 100, rotate: 0.12),
          _bgRect(top: 20, right: -70, width: 120, height: 80, rotate: -0.08),
          _bgRect(top: 90, right: -40, width: 140, height: 90),

          // 🔹 BOTTOM-LEFT Decorative Rectangles (Sweeping Upward)
          _bgRect(
            top: 150,
            left: -85,
            width: 200,
            height: 130,
            rotate: -0.18, // ⬅ stronger tilt from bottom
            borderOpacity: 0.08,
          ),
          _bgRect(
            top: 200,
            left: -55,
            width: 150,
            height: 100,
            rotate: -0.10,
            borderOpacity: 0.08,
          ),
          _bgRect(
            top: 255,
            left: -25,
            width: 170,
            height: 110,
            rotate: -0.04,
            borderOpacity: 0.08,
          ),
          /*_bgRect(top: 280, left: -120, width: 220, height: 140, rotate: 0.5, borderOpacity: 0.08),
          _bgRect(top: 240, left: -80, width: 180, height: 120, rotate: 0.45, borderOpacity: 0.08),
          _bgRect(top: 200, left: -50, width: 160, height: 100, rotate: 0.4, borderOpacity: 0.08),
          _bgRect(top: 160, left: -20, width: 140, height: 90, rotate: 0.35, borderOpacity: 0.08),*/
        ],
      ),
    );
  }

  // 🔲 Decorative Background Rectangle
  Widget _bgRect({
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
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          'assets/images/onlyLogo_White.png',
          height: 40, // adjust to match design
        ),
        // Icon(Icons.medical_services, size: 44, color: Colors.white),
        SizedBox(height: 8),

        Text("Pharmit", style: AppTextStyles.appTitle),

        SizedBox(height: 4),

        Text("MR Reporting System", style: AppTextStyles.appSubtitle),

        SizedBox(height: 16),
      ],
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

          const SizedBox(height: 20),

          UserIdTextField(controller: userIdController),

          const SizedBox(height: 20),

          Text("Enter OTP", style: AppTextStyles.sectionLabel),

          const SizedBox(height: 10),

          // OTP Input Boxes
          LayoutBuilder(
            builder: (context, constraints) {
              final totalWidth = constraints.maxWidth;
              final boxWidth = (totalWidth - (5 * 8)) / 6; // spacing-aware
              final size = boxWidth.clamp(36.0, 44.0).toDouble();

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  6,
                  (index) => SizedBox(
                    width: size,
                    height: size + 6,
                    child: _OtpBox(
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
              );
            },
          ),

          /* Row(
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
          ),*/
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

          const SizedBox(height: 20),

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

                // 👉 Navigate to Set MPIN screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SetMpinScreen(),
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

// 📦 Stateless Widget: Individual OTP Input Box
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
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate responsive font size based on box width
        final boxWidth = constraints.maxWidth;
        final fontSize = (boxWidth * 0.5).clamp(16.0, 22.0);

        return Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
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
                borderSide: const BorderSide(
                  color: AppColors.darkPurple,
                  width: 2,
                ),
              ),
            ),
            onChanged: onChanged,
          ),
        );
      },
    );
  }
}*/

import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/footer.dart';
import '/components/user_id_text_field.dart';
import '/components/primary_button.dart';
import '/components/app_text_styles.dart';
import 'set_mpin_screen.dart';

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
      bottomNavigationBar: const AppFooter(),
      body: Stack(
        children: [
          _HeaderBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = constraints.maxHeight;
                final screenWidth = constraints.maxWidth;

                // Determine if screen is very small or in landscape
                final isSmallScreen =
                    screenHeight < 600 || screenWidth > screenHeight;

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: screenHeight),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isSmallScreen ? 16 : 20,
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: isSmallScreen ? 16 : 30),
                            _HeaderSection(isSmallScreen: isSmallScreen),
                            SizedBox(height: isSmallScreen ? 16 : 32),
                            _OtpCard(
                              userIdController: _userIdController,
                              otpControllers: _otpControllers,
                              otpFocusNodes: _otpFocusNodes,
                              isSmallScreen: isSmallScreen,
                            ),
                            SizedBox(height: isSmallScreen ? 16 : 28),
                          ],
                        ),
                      ),
                    ),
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

// 🎨 Stateless Widget: Header Background with Gradient
class _HeaderBackground extends StatelessWidget {
  const _HeaderBackground();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenHeight = constraints.maxHeight;
        final isSmallScreen = screenHeight < 600;

        return SizedBox(
          height:
              MediaQuery.of(context).size.height *
              (isSmallScreen ? 0.35 : 0.42),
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

              // 🔹 TOP-RIGHT Decorative Rectangles
              _bgRect(
                top: -40,
                right: -30,
                width: 160,
                height: 100,
                rotate: 0.12,
              ),
              _bgRect(
                top: 20,
                right: -70,
                width: 120,
                height: 80,
                rotate: -0.08,
              ),
              _bgRect(top: 90, right: -40, width: 140, height: 90),

              // 🔹 BOTTOM-LEFT Decorative Rectangles (Sweeping Upward)
              _bgRect(
                top: 150,
                left: -85,
                width: 200,
                height: 130,
                rotate: -0.18,
                borderOpacity: 0.08,
              ),
              _bgRect(
                top: 200,
                left: -55,
                width: 150,
                height: 100,
                rotate: -0.10,
                borderOpacity: 0.08,
              ),
              _bgRect(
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
      },
    );
  }

  // 🔲 Decorative Background Rectangle
  Widget _bgRect({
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
}

class _HeaderSection extends StatelessWidget {
  final bool isSmallScreen;

  const _HeaderSection({required this.isSmallScreen});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          'assets/images/onlyLogo_White.png',
          height: isSmallScreen ? 32 : 40,
        ),
        SizedBox(height: isSmallScreen ? 6 : 8),

        Text(
          "Pharmit",
          style: AppTextStyles.appTitle.copyWith(
            fontSize: isSmallScreen ? 22 : null,
          ),
        ),

        SizedBox(height: isSmallScreen ? 2 : 4),

        Text(
          "MR Reporting System",
          style: AppTextStyles.appSubtitle.copyWith(
            fontSize: isSmallScreen ? 12 : null,
          ),
        ),

        SizedBox(height: isSmallScreen ? 12 : 16),
      ],
    );
  }
}

class _OtpCard extends StatelessWidget {
  final TextEditingController userIdController;
  final List<TextEditingController> otpControllers;
  final List<FocusNode> otpFocusNodes;
  final bool isSmallScreen;

  const _OtpCard({
    required this.userIdController,
    required this.otpControllers,
    required this.otpFocusNodes,
    required this.isSmallScreen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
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
          Center(
            child: Column(
              children: [
                Text(
                  "Verify Your Identity",
                  style: AppTextStyles.screenTitle.copyWith(
                    fontSize: isSmallScreen ? 18 : null,
                  ),
                ),

                SizedBox(height: isSmallScreen ? 4 : 6),
                Text(
                  "Enter your User ID to receive OTP",
                  style: AppTextStyles.helperText.copyWith(
                    fontSize: isSmallScreen ? 12 : null,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: isSmallScreen ? 14 : 20),

          UserIdTextField(controller: userIdController),

          SizedBox(height: isSmallScreen ? 14 : 20),

          Text(
            "Enter OTP",
            style: AppTextStyles.sectionLabel.copyWith(
              fontSize: isSmallScreen ? 13 : null,
            ),
          ),

          SizedBox(height: isSmallScreen ? 8 : 10),

          // OTP Input Boxes
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              6,
              (index) => Flexible(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 3 : 4,
                  ),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: _OtpBox(
                      controller: otpControllers[index],
                      focusNode: otpFocusNodes[index],
                      isSmallScreen: isSmallScreen,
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
              ),
            ),
          ),

          SizedBox(height: isSmallScreen ? 8 : 12),

          // OTP Info Text
          Text(
            "OTP sent to your registered mobile number",
            style: AppTextStyles.helperText.copyWith(
              fontSize: isSmallScreen ? 11 : null,
            ),
          ),

          SizedBox(height: isSmallScreen ? 4 : 6),

          // Resend OTP Timer
          Text.rich(
            TextSpan(
              text: 'Resend OTP ',
              style: AppTextStyles.resendOtp.copyWith(
                fontSize: isSmallScreen ? 12 : null,
              ),
              children: [
                TextSpan(
                  text: '00:30',
                  style: AppTextStyles.otpTimer.copyWith(
                    fontSize: isSmallScreen ? 12 : null,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: isSmallScreen ? 14 : 20),

          // Verify Button
          SizedBox(
            width: double.infinity,
            height: isSmallScreen ? 46 : 52,
            child: PrimaryButton(
              title: "Verify OTP",
              onPressed: () {
                String userId = userIdController.text;
                String otp = otpControllers.map((c) => c.text).join();

                print("User ID: $userId, OTP: $otp");

                // 👉 Navigate to Set MPIN screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SetMpinScreen(),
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

// 📦 Stateless Widget: Individual OTP Input Box
class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String>? onChanged;
  final bool isSmallScreen;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.isSmallScreen,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      maxLength: 1,
      style: TextStyle(
        fontSize: isSmallScreen ? 16 : 20,
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        counterText: "",
        contentPadding: EdgeInsets.zero,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isSmallScreen ? 8 : 10),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isSmallScreen ? 8 : 10),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isSmallScreen ? 8 : 10),
          borderSide: const BorderSide(color: AppColors.darkPurple, width: 2),
        ),
      ),
      onChanged: onChanged,
    );
  }
}
