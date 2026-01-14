import 'package:flutter/material.dart';
import '../mobileview/otp_verify_screen.dart';

class MascotIntroScreen extends StatefulWidget {
  const MascotIntroScreen({Key? key}) : super(key: key);

  @override
  State<MascotIntroScreen> createState() => _MascotIntroScreenState();
}

class _MascotIntroScreenState extends State<MascotIntroScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _exitController;

  late Animation<double> _floatAnimation;
  late Animation<Offset> _exitAnimation;

  bool _isExiting = false;

  @override
  void initState() {
    super.initState();

    /// Floating animation (up & down – 2 seconds)
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: 0, end: -20).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    /// Exit animation (diagonal up)
    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _exitAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(1.2, -1.2),
    ).animate(CurvedAnimation(parent: _exitController, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    _floatController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  void _onGetStarted() async {
    setState(() => _isExiting = true);
    _floatController.stop();

    await _exitController.forward();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OtpVerifyScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FF),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),

            /// Mascot Animation
            SlideTransition(
              position: _isExiting
                  ? _exitAnimation
                  : AlwaysStoppedAnimation(Offset.zero),
              child: AnimatedBuilder(
                animation: _floatAnimation,
                builder: (_, child) {
                  return Transform.translate(
                    offset: Offset(0, _floatAnimation.value),
                    child: child,
                  );
                },
                child: Image.asset('assets/images/flying.jpeg', height: 200),
              ),
            ),

            const Spacer(),

            /// Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _onGetStarted,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B2EFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: const Text(
                    "Let’s Get Started",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dummy next screen (replace with Login / OTP screen)
class NextScreen extends StatelessWidget {
  const NextScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Next Screen", style: TextStyle(fontSize: 22))),
    );
  }
}
