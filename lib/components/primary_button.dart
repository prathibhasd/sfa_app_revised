import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final double borderRadius;
  final double fontSize;
  final FontWeight fontWeight;

  const PrimaryButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.borderRadius = 30,
    this.fontSize = 20,
    this.fontWeight = FontWeight.w600,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // full-width like your design
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkPurple,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
          elevation: 3,
        ),
        onPressed: onPressed,
        child: Text(
          title,
          style: AppTextStyles.whiteTitle(fontSize: fontSize, fontWeight: fontWeight),
        ),

        /* Text(
          
          title,
          style: TextStyle(color: Colors.white, fontSize: fontSize, fontWeight: fontWeight),
        ),*/
      ),
    );
  }
}
