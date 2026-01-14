import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/primary_button.dart';
import '/components/footer.dart';
import '/components/footer_tab.dart';
import 'dashboardscreen1tab.dart';
//import 'forgot_mpin_screen.dart';

class ResetMpinTabletScreen extends StatefulWidget {
  const ResetMpinTabletScreen({super.key});

  @override
  State<ResetMpinTabletScreen> createState() => _ResetMpinTabletScreenState();
}

class _ResetMpinTabletScreenState extends State<ResetMpinTabletScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                // Left side - Purple header section
                Expanded(flex: 1, child: _LeftHeaderSection()),

                // Right side - White card section
                Expanded(
                  flex: 1,
                  child: SafeArea(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const _ResetMpinCard(),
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /* @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      bottomNavigationBar: const TabFooter(),
      body: Row(
        children: [
          // Left side - Purple header section
          Expanded(flex: 1, child: _LeftHeaderSection()),

          // Right side - White card section
          Expanded(
            flex: 1,
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [_ResetMpinCard()],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }*/
}

class _LeftHeaderSection extends StatelessWidget {
  const _LeftHeaderSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.darkPurple, AppColors.darkPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Background rectangles
          _bgRect(top: -40, right: -30, width: 160, height: 100, rotate: 0.12),
          _bgRect(top: 20, right: -70, width: 120, height: 80, rotate: -0.08),
          _bgRect(top: 90, right: -40, width: 140, height: 90),
          _bgRect(top: 150, left: -85, width: 200, height: 130, rotate: -0.18, borderOpacity: 0.08),
          _bgRect(top: 200, left: -55, width: 150, height: 100, rotate: -0.10, borderOpacity: 0.08),
          _bgRect(top: 255, left: -25, width: 170, height: 110, rotate: -0.04, borderOpacity: 0.08),
          _bgRect(bottom: 100, right: -60, width: 180, height: 120, rotate: 0.15, borderOpacity: 0.08),
          _bgRect(bottom: -40, left: -50, width: 160, height: 100, rotate: -0.12, borderOpacity: 0.08),

          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/onlyLogo_White.png', height: 60),
                const SizedBox(height: 16),
                const Text("Pharmit", style: AppTextStyles.appTitle),
                const SizedBox(height: 8),
                const Text("MR Reporting System", style: AppTextStyles.appSubtitle),
                const SizedBox(height: 40),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    "Secure access to your\nbusiness insights",
                    style: TextStyle(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.w400, height: 1.5),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bgRect({
    double? top,
    double? bottom,
    double? left,
    double? right,
    double width = 120,
    double height = 80,
    double rotate = 0,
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
            border: Border.all(color: Colors.white.withOpacity(borderOpacity), width: borderWidth),
          ),
        ),
      ),
    );
  }
}

class _ResetMpinCard extends StatefulWidget {
  const _ResetMpinCard();

  @override
  State<_ResetMpinCard> createState() => _ResetMpinCardState();
}

class _ResetMpinCardState extends State<_ResetMpinCard> {
  final mpinControllers = List.generate(4, (_) => TextEditingController());
  final confirmControllers = List.generate(4, (_) => TextEditingController());

  final mpinFocus = List.generate(4, (_) => FocusNode());
  final confirmFocus = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in mpinControllers) c.dispose();
    for (var c in confirmControllers) c.dispose();
    for (var f in mpinFocus) f.dispose();
    for (var f in confirmFocus) f.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 480),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 25, offset: const Offset(0, 12))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                SizedBox(
                  height: 48,
                  child: Stack(
                    alignment: Alignment.center,
                    children: const [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(Icons.arrow_back, color: Colors.black, size: 40),
                      ),
                      Icon(Icons.check_circle, color: Colors.green, size: 40),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text("Reset Your MPIN", style: AppTextStyles.screenTitle),
                const SizedBox(height: 6),
                const FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "OTP verified successfully! Create a new MPIN",
                    style: AppTextStyles.helperText,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          Row(
            children: const [
              Icon(Icons.lock, size: 20, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Text("Enter New MPIN", style: AppTextStyles.sectionLabel),
            ],
          ),
          const SizedBox(height: 12),
          _pinRow(mpinControllers, mpinFocus),

          const SizedBox(height: 24),

          Row(
            children: const [
              Icon(Icons.check_circle, size: 20, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Text("Confirm New MPIN", style: AppTextStyles.sectionLabel),
            ],
          ),
          const SizedBox(height: 12),
          _pinRow(confirmControllers, confirmFocus),

          const SizedBox(height: 16),
          const Text("MPIN should be 4 digits", style: AppTextStyles.helperText),

          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.verified_user, size: 18, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Expanded(child: Text("Do not share your MPIN with anyone", style: AppTextStyles.sectionLabel)),
            ],
          ),

          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: PrimaryButton(
              title: "Reset MPIN",
              onPressed: () {
                final mpin = mpinControllers.map((e) => e.text).join();
                final confirm = confirmControllers.map((e) => e.text).join();
                debugPrint("New MPIN: $mpin | Confirm: $confirm");
                Navigator.push(context, MaterialPageRoute(builder: (context) => const DashboardTabletScreen()));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _pinRow(List<TextEditingController> ctrls, List<FocusNode> focus) {
    const int pinLength = 4;
    const double spacing = 12;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double totalSpacing = spacing * (pinLength - 1);
        final double boxWidth = (constraints.maxWidth - totalSpacing) / pinLength;

        return Row(
          children: List.generate(pinLength, (i) {
            return Padding(
              padding: EdgeInsets.only(right: i == pinLength - 1 ? 0 : spacing),
              child: SizedBox(
                width: boxWidth.clamp(48, 64),
                height: 56,
                child: TextField(
                  controller: ctrls[i],
                  focusNode: focus[i],
                  maxLength: 1,
                  obscureText: true,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  decoration: InputDecoration(
                    counterText: "",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.darkPurple, width: 2),
                    ),
                  ),
                  onChanged: (v) {
                    if (v.isNotEmpty && i < pinLength - 1) {
                      focus[i + 1].requestFocus();
                    } else if (v.isEmpty && i > 0) {
                      focus[i - 1].requestFocus();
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
