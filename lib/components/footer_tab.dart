import 'package:flutter/material.dart';

import '/components/app_text_styles.dart';

class TabFooter extends StatelessWidget {
  const TabFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
        width: double.infinity, // ensures full-width centering
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text.rich(
              TextSpan(
                text: 'Need help? ',
                style: AppTextStyles.supportLabel,
                children: [TextSpan(text: 'Contact Support', style: AppTextStyles.supportAction)],
              ),
              textAlign: TextAlign.center, // important
            ),
            const SizedBox(height: 6),
            Text('v2.1.0', style: AppTextStyles.appVersion, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

/*class TabFooter extends StatelessWidget {
  const TabFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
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
}*/
