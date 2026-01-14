import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/primary_button.dart';
import '/components/footer.dart';
import 'reset_pin_tab.dart';

//import 'mpin_login_screen.dart';

class SetMpinScreen extends StatefulWidget {
  const SetMpinScreen({super.key});

  @override
  State<SetMpinScreen> createState() => _SetMpinScreenState();
}

class _SetMpinScreenState extends State<SetMpinScreen> {
  final mpinControllers = List.generate(5, (_) => TextEditingController());
  final confirmControllers = List.generate(5, (_) => TextEditingController());

  final mpinFocus = List.generate(5, (_) => FocusNode());
  final confirmFocus = List.generate(5, (_) => FocusNode());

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
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [_MpinCard(), const SizedBox(height: 20), const AppFooter()],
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
          _buildBgRect(top: -40, right: -30, width: 160, height: 100, rotate: 0.12),
          _buildBgRect(top: 60, right: -70, width: 120, height: 80, rotate: -0.08),
          _buildBgRect(top: 140, right: -40, width: 140, height: 90),
          _buildBgRect(bottom: 200, left: -85, width: 200, height: 130, rotate: -0.18, borderOpacity: 0.08),
          _buildBgRect(bottom: 120, left: -55, width: 150, height: 100, rotate: -0.10, borderOpacity: 0.08),
          _buildBgRect(bottom: 50, left: -25, width: 170, height: 110, rotate: -0.04, borderOpacity: 0.08),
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
                  style: AppTextStyles.helperText.copyWith(color: Colors.white70),
                  textAlign: TextAlign.center,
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
            border: Border.all(color: Colors.white.withOpacity(borderOpacity), width: borderWidth),
          ),
        ),
      ),
    );
  }
}

class _MpinCard extends StatefulWidget {
  const _MpinCard();

  @override
  State<_MpinCard> createState() => _MpinCardState();
}

class _MpinCardState extends State<_MpinCard> {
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
          const Center(
            child: Column(
              children: [
                Text("Set Your MPIN", style: AppTextStyles.screenTitle),
                SizedBox(height: 6),
                Text("Create a 4-digit MPIN for quick login", style: AppTextStyles.helperText),
              ],
            ),
          ),

          const SizedBox(height: 24),
          Row(
            children: [
              Icon(Icons.lock, size: 20, color: AppColors.darkPurple),
              SizedBox(width: 8),
              const Text("Enter MPIN", style: AppTextStyles.sectionLabel),
            ],
          ),
          const SizedBox(height: 10),
          _pinRow(mpinControllers, mpinFocus),

          const SizedBox(height: 22),
          Row(
            children: [
              Icon(Icons.check_circle, size: 20, color: AppColors.darkPurple),
              SizedBox(width: 8),
              const Text("Confirm MPIN", style: AppTextStyles.sectionLabel),
            ],
          ),
          const SizedBox(height: 10),
          _pinRow(confirmControllers, confirmFocus),

          const SizedBox(height: 12),
          const Text("MPIN should be 4 digits", style: AppTextStyles.helperText),

          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.verified_user, size: 18, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Expanded(
                child: Text("Do not share your MPIN with anyone", style: AppTextStyles.sectionLabel, softWrap: true),
              ),
            ],
          ),

          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: PrimaryButton(
              title: "Set MPIN",
              onPressed: () {
                final mpin = mpinControllers.map((e) => e.text).join();
                final confirm = confirmControllers.map((e) => e.text).join();

                debugPrint("MPIN: $mpin | Confirm: $confirm");
                Navigator.push(context, MaterialPageRoute(builder: (context) => ResetMpinTabletScreen()));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _pinRow(List<TextEditingController> ctrls, List<FocusNode> focus) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const int pinLength = 4;
        const double spacing = 10;

        // available width after spacing
        final double totalSpacing = spacing * (pinLength - 1);
        final double boxWidth = (constraints.maxWidth - totalSpacing) / pinLength;

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: List.generate(pinLength, (i) {
            return Padding(
              padding: EdgeInsets.only(right: i == pinLength - 1 ? 0 : spacing),
              child: SizedBox(
                width: boxWidth.clamp(50, 70),
                height: 64,
                child: TextField(
                  controller: ctrls[i],
                  focusNode: focus[i],
                  maxLength: 1,
                  obscureText: true,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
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
