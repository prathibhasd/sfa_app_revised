import 'package:flutter/material.dart';

class PharmitTabletScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: [
            // Left Panel
            Container(
              width: constraints.maxWidth * 0.4,
              height: constraints.maxHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1A0C36), Color(0xFF2B145F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.medical_services_outlined,
                      color: Colors.white,
                      size: 60,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Pharmit",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "MR Reporting System",
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Secure access to your business insights",
                      style: TextStyle(color: Colors.white54),
                    ),
                  ],
                ),
              ),
            ),
            // Right Panel
            Container(
              width: constraints.maxWidth * 0.6,
              height: constraints.maxHeight,
              color: Color(0xFFF7F7FA),
              child: Center(
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    width: 420,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Section
                        Row(
                          children: [
                            BackButton(),
                            Text(
                              "Forgot MPIN?",
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        Text("Verify your mobile number to reset MPIN"),
                        SizedBox(height: 16),
                        // Mobile Number Field
                        Text("Mobile Number"),
                        TextField(
                          decoration: InputDecoration(
                            prefixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [Icon(Icons.phone), Text("+91")],
                            ),
                            hintText: "Enter mobile number",
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 16),
                        // OTP Section
                        Text("Enter OTP"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(6, (index) {
                            return Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            );
                          }),
                        ),
                        Text("OTP sent to your registered mobile"),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text("00:30"),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "Resend OTP",
                            style: TextStyle(color: Colors.purple),
                          ),
                        ),
                        SizedBox(height: 16),
                        // Primary Button
                        /* ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            primary:
                                LinearGradient(
                                  colors: [
                                    Color(0xFF1A0C36),
                                    Color(0xFF2B145F),
                                  ],
                                ).createShader(
                                  Rect.fromLTWH(0.0, 0.0, 200.0, 70.0),
                                ), // Dark purple gradient
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            minimumSize: Size(double.infinity, 48),
                          ),
                          child: Text("Verify & Continue"),
                        ),*/
                        SizedBox(height: 16),
                        // Footer
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text.rich(
                              TextSpan(
                                text: "Remember your MPIN? ",
                                children: [
                                  TextSpan(
                                    text: "Login",
                                    style: TextStyle(color: Colors.purple),
                                  ),
                                ],
                              ),
                            ),
                            Text("Need help? Contact Support"),
                            Text("App version: v2.1.0"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
