import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/primary_button.dart';
import '/components/footer.dart';
import '/components/footer_tab.dart';
import 'set_mpin_tab.dart';
//import 'reset_mpin.dart';

class MpinLoginScreen extends StatefulWidget {
  const MpinLoginScreen({super.key});

  @override
  State<MpinLoginScreen> createState() => _MpinLoginScreenState();
}

class _MpinLoginScreenState extends State<MpinLoginScreen> {
  final List<TextEditingController> _pinControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  int _currentAdIndex = 0;

  @override
  void dispose() {
    for (final c in _pinControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          // Left Side - Ad Banner
          Expanded(flex: 45, child: _buildAdBanner()),
          // Right Side - Purple Brand Strip + Login Form
          Expanded(
            flex: 55,
            child: Column(
              children: [
                // Purple Brand Strip on top
                _buildPurpleBrandStrip(),
                // Login Form below - centered
                Expanded(
                  child: SafeArea(
                    child: SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight:
                              MediaQuery.of(context).size.height -
                              100, // Adjust as needed
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 40,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _loginCard(),
                              const SizedBox(height: 20),
                              const TabFooter(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  /* Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          // Left Side - Ad Banner
          Expanded(flex: 45, child: _buildAdBanner()),
          // Right Side - Purple Brand Strip + Login Form
          Expanded(
            flex: 55,
            child: Column(
              children: [
                // Purple Brand Strip on top
                _buildPurpleBrandStrip(),
                // Login Form below
                Expanded(
                  child: SafeArea(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 40,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _loginCard(),
                          const SizedBox(height: 20),
                          const TabFooter(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }*/

  // Ad Banner Section
  Widget _buildAdBanner() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFB8D4E8), Color(0xFFE5F0F7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Ad content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Medical imagery placeholder
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.medical_services_outlined,
                    size: 80,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Introducing",
                  style: TextStyle(
                    fontSize: 24,
                    color: Color(0xFF2C3E50),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "CardioShield",
                  style: TextStyle(
                    fontSize: 38,
                    color: Color(0xFF1A252F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Advanced Cardiovascular Protection",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF5D6D7E),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          // Ad label
          Positioned(
            top: 40,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Text(
                "Ad",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5D6D7E),
                ),
              ),
            ),
          ),
          // Carousel dots
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: index == _currentAdIndex ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: index == _currentAdIndex
                        ? Colors.white
                        : Colors.white.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // Purple Brand Strip
  Widget _buildPurpleBrandStrip() {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.darkPurple, AppColors.darkPurple],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('assets/images/onlyLogo_White.png', height: 40),
          const SizedBox(width: 8),
          Text("Pharmit", style: AppTextStyles.appTitle),
        ],
      ),
    );
  }

  Widget _loginCard() {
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
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Welcome Back", style: AppTextStyles.screenTitle),
          const SizedBox(height: 6),
          const Text(
            "Enter your MPIN to continue",
            style: AppTextStyles.helperText,
          ),
          const SizedBox(height: 22),

          // Enter MPIN label
          Row(
            children: [
              Icon(Icons.lock_outline, size: 18, color: AppColors.darkPurple),
              const SizedBox(width: 6),
              const Text("Enter MPIN", style: AppTextStyles.sectionLabel),
            ],
          ),
          const SizedBox(height: 12),

          // MPIN boxes
          _mpinRow(),

          const SizedBox(height: 22),

          // Login button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: PrimaryButton(
              title: "Login",
              onPressed: () {
                final mpin = _pinControllers.map((e) => e.text).join();
                debugPrint("MPIN: $mpin");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SetMpinScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 14),

          // Forgot MPIN
          TextButton(
            onPressed: () {},
            child: Text(
              "Forgot MPIN?",
              style: AppTextStyles.sectionLabel.copyWith(
                color: AppColors.darkPurple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 4),

          TextButton(
            onPressed: () {},
            child: const Text(
              "Use different account",
              style: AppTextStyles.helperText,
            ),
          ),
        ],
      ),
    );
  }

  // MPIN Row
  Widget _mpinRow() {
    return LayoutBuilder(
      builder: (context, constraints) {
        const int pinLength = 4;
        const double spacing = 10;

        // available width after spacing
        final double totalSpacing = spacing * (pinLength - 1);
        final double boxWidth =
            (constraints.maxWidth - totalSpacing) / pinLength;

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: List.generate(pinLength, (i) {
            return Padding(
              padding: EdgeInsets.only(right: i == pinLength - 1 ? 0 : spacing),
              child: SizedBox(
                width: boxWidth.clamp(50, 70),
                height: 64,
                child: TextField(
                  controller: _pinControllers[i],
                  focusNode: _focusNodes[i],
                  maxLength: 1,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    counterText: "",
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.cardBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.darkPurple,
                        width: 2,
                      ),
                    ),
                  ),
                  onChanged: (v) {
                    if (v.isNotEmpty && i < pinLength - 1) {
                      _focusNodes[i + 1].requestFocus();
                    } else if (v.isEmpty && i > 0) {
                      _focusNodes[i - 1].requestFocus();
                    }
                  },
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
