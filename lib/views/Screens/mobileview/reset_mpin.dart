import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/primary_button.dart';
import '/components/footer.dart';
import 'forgot_mpin_screen.dart';

class ResetMpinScreen extends StatefulWidget {
  const ResetMpinScreen({super.key});

  @override
  State<ResetMpinScreen> createState() => _ResetMpinScreenState();
}

class _ResetMpinScreenState extends State<ResetMpinScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      bottomNavigationBar: const AppFooter(),
      body: Stack(
        children: [
          const _HeaderBackground(),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: const [
                  SizedBox(height: 16),
                  Center(child: _HeaderSection()),
                  SizedBox(height: 22),
                  _ResetMpinCard(),
                  SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderBackground extends StatelessWidget {
  const _HeaderBackground();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.42,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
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

          _bgRect(top: -40, right: -30, width: 160, height: 100, rotate: 0.12),
          _bgRect(top: 20, right: -70, width: 120, height: 80, rotate: -0.08),
          _bgRect(top: 90, right: -40, width: 140, height: 90),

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
  }

  Widget _bgRect({
    double? top,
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
      left: left,
      right: right,
      child: Transform.rotate(
        angle: rotate,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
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
        //Icon(Icons.medical_services, size: 44, color: Colors.white),
        SizedBox(height: 8),
        Text("Pharmit", style: AppTextStyles.appTitle),
        SizedBox(height: 4),
        Text("MR Reporting System", style: AppTextStyles.appSubtitle),
        SizedBox(height: 16),
      ],
    );
  }
}

class _ResetMpinCard extends StatefulWidget {
  const _ResetMpinCard();

  @override
  State<_ResetMpinCard> createState() => _ResetMpinCardState();
}

class _ResetMpinCardState extends State<_ResetMpinCard> {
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
                SizedBox(
                  height: 48,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Left arrow
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                          size: 40,
                        ),
                      ),

                      // Center tick
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 40,
                      ),
                    ],
                  ),
                ),

                /*Icon(
                  Icons.arrow_left, // Use the appropriate icon for a left arrow
                  color: Colors.black, // Choose a suitable color for the arrow
                  size: 40, // Adjust size as needed
                ),
                SizedBox(width: 8),
                Icon(Icons.check_circle, color: Colors.green, size: 40),*/
                SizedBox(height: 12),
                Text("Reset Your MPIN", style: AppTextStyles.screenTitle),
                SizedBox(height: 6),
                FittedBox(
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

          const SizedBox(height: 24),

          Row(
            children: const [
              Text("Enter New MPIN", style: AppTextStyles.sectionLabel),
              SizedBox(width: 8),
              Icon(Icons.lock, size: 20, color: AppColors.darkPurple),
            ],
          ),
          const SizedBox(height: 10),
          _pinRow(mpinControllers, mpinFocus),

          const SizedBox(height: 22),

          Row(
            children: const [
              Text("Confirm New MPIN", style: AppTextStyles.sectionLabel),
              SizedBox(width: 8),
              Icon(Icons.check_circle, size: 20, color: AppColors.darkPurple),
            ],
          ),
          const SizedBox(height: 10),
          _pinRow(confirmControllers, confirmFocus),

          const SizedBox(height: 12),
          const Text(
            "MPIN should be 4 digits",
            style: AppTextStyles.helperText,
          ),

          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.verified_user, size: 18, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Do not share your MPIN with anyone",
                  style: AppTextStyles.sectionLabel,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: PrimaryButton(
              title: "Reset MPIN",
              onPressed: () {
                final mpin = mpinControllers.map((e) => e.text).join();
                final confirm = confirmControllers.map((e) => e.text).join();
                debugPrint("New MPIN: $mpin | Confirm: $confirm");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ForgotMpinScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _pinRow(List<TextEditingController> ctrls, List<FocusNode> focus) {
    const int pinLength = 5;
    const double spacing = 10;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double totalSpacing = spacing * (pinLength - 1);
        final double boxWidth =
            (constraints.maxWidth - totalSpacing) / pinLength;

        return Row(
          children: List.generate(pinLength, (i) {
            return Padding(
              padding: EdgeInsets.only(right: i == pinLength - 1 ? 0 : spacing),
              child: SizedBox(
                width: boxWidth.clamp(36, 48),
                height: 52,
                child: TextField(
                  controller: ctrls[i],
                  focusNode: focus[i],
                  maxLength: 1,
                  obscureText: true,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    counterText: "",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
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
