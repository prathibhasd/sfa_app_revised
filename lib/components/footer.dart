import 'package:flutter/material.dart';

import '/components/app_text_styles.dart';

class AppFooter extends StatelessWidget {
  final bool compact;
  const AppFooter({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: 'Need help? ',
                    style: AppTextStyles.supportLabel,
                    children: [TextSpan(text: 'Contact Support', style: AppTextStyles.supportAction)],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text('v2.1.0', style: AppTextStyles.appVersion),
            ],
          ),
        ),
      );
    } else {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text.rich(
                TextSpan(
                  text: 'Need help? ',
                  style: AppTextStyles.supportLabel,
                  children: [TextSpan(text: 'Contact Support', style: AppTextStyles.supportAction)],
                ),
              ),

              const SizedBox(height: 6),
              Text('v2.1.0', style: AppTextStyles.appVersion),
            ],
          ),
        ),
      );
    }
  }
}
