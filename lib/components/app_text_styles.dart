import 'package:flutter/material.dart';
import '/components/color.dart';

class AppTextStyles {
  // 🔹 App Name
  static const TextStyle titleText = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static const TextStyle appTitle = TextStyle(
    color: AppColors.white,
    fontSize: 32,
    fontWeight: FontWeight.w700,
  );

  // 🔹 App Subtitle
  static const TextStyle appSubtitle = TextStyle(
    color: AppColors.white,
    fontSize: 26,
    fontWeight: FontWeight.w800,
  );

  // 🔹 Section Headings
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.darkPurple,
  );

  // 🔹 Normal Body Text
  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    color: AppColors.grey,
  );

  // 🔹 Button Text
  static const TextStyle buttonText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle screenTitle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  // 🔹 Helper / Description Text
  static const TextStyle helperText = TextStyle(
    fontSize: 16,
    color: AppColors.hintText,
    fontWeight: FontWeight.w400,
  );
  // 🔹 Section Label
  static const TextStyle sectionLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle resendOtp = TextStyle(
    color: AppColors.darkPurple,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle otpTimer = TextStyle(
    fontSize: 14,
    color: Colors.grey,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle supportLabel = TextStyle(
    fontSize: 14,
    color: Colors.grey,
    fontWeight: FontWeight.w400,
  );

  // 🔹 Support Action (Purple)
  static const TextStyle supportAction = TextStyle(
    fontSize: 14,
    color: AppColors.darkPurple,
    fontWeight: FontWeight.w600,
  );
  // 🔹 App Version Text
  static const TextStyle appVersion = TextStyle(
    fontSize: 12,
    color: Colors.grey,
    fontWeight: FontWeight.w400,
  );

  static TextStyle whiteTitle({
    double fontSize = 20,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return TextStyle(
      color: Colors.white,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static const TextStyle bodyTextminiprofile = TextStyle(
    fontSize: 16, // can increase to 16 if needed
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );
  static const TextStyle bodyTextmini = TextStyle(
    fontSize: 16, // can increase to 16 if needed
    fontWeight: FontWeight.w400,
    color: AppColors.lightGreyBackground,
  );

  static const TextStyle headerTitle = TextStyle(
    fontSize: 24, // you can change to 26/28 later
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const TextStyle greeting = TextStyle(
    fontSize: 18, // use 20 if needed
    fontWeight: FontWeight.w600,
    color: AppColors.lightRoseOverlay, // change based on background
  );

  static const TextStyle bodyTextcall = TextStyle(
    fontSize: 16, // can increase to 16 if needed
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );
  // Base (shared properties)
  static const TextStyle filterLabelBase = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  // Unselected
  static final TextStyle filterLabel = filterLabelBase.copyWith(
    color: AppColors.primaryDark,
  );

  static final TextStyle filterLabelSelected = filterLabelBase.copyWith(
    color: AppColors.white,
  );

  // Base style (shared)
  static const TextStyle toggleLabelBase = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  // Unselected
  static final TextStyle toggleLabel = toggleLabelBase.copyWith(
    color: AppColors.textPrimary,
  );

  // Selected
  static final TextStyle toggleLabelSelected = toggleLabelBase.copyWith(
    color: AppColors.white,
  );

  // Base for small labels
  static const TextStyle smallLabelBase = TextStyle(fontSize: 12);

  // Selected
  static const TextStyle smallLabelSelected = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  // Unselected
  static const TextStyle smallLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle filterTabs = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Color.fromARGB(255, 28, 27, 27),
  );
  static const TextStyle employeecard = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Color.fromARGB(255, 28, 27, 27),
  );
  static const TextStyle pageTitleWhite = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
  static const TextStyle sectionTitleLight = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Color.fromARGB(255, 237, 234, 234),
  );
  static const TextStyle dateValue = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle secondaryText = TextStyle(
    color: Colors.grey,
    fontSize: 13, // optional but recommended for hierarchy
  );

  static const TextStyle semiBold = TextStyle(fontWeight: FontWeight.w600);

  static const TextStyle statusText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle buttonTextdetail = TextStyle(
    fontWeight: FontWeight.w600,
  );
  static const TextStyle bottomBarTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );
  static TextStyle reportDeviation(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return TextStyle(
      fontSize: width < 360 ? 18 : 20,
      fontWeight: FontWeight.w600,
      color: Colors.black, // change if needed
    );
  }

  static TextStyle dateText(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return TextStyle(
      fontSize: width < 360 ? 11 : 12,
      color: const Color.fromARGB(255, 88, 86, 86),
      fontWeight: FontWeight.w400,
    );
  }

  static const TextStyle deviationLocationTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.black87, // adjust if needed
  );

  static const TextStyle areaInfo = TextStyle(
    fontSize: 12,
    color: Colors.grey,
    fontWeight: FontWeight.w400,
  );

  static TextStyle filterLabelreportdeviation({required bool selected}) {
    return TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: selected ? Colors.white : Colors.black54,
    );
  }

  static const TextStyle semiBold14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle reasonSectionTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: Colors.black87, // optional
  );
  static const TextStyle reasonLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: Colors.black87, // optional
  );
  static const TextStyle cancelText = TextStyle(
    color: Color.fromARGB(255, 121, 120, 118),
    fontWeight: FontWeight.w700,
    fontSize: 14, // optional – remove if you want it inherited
  );
}

class AppButtonStyles {
  AppButtonStyles._();

  /// Light background elevated button (used for filters / tabs)
  static final ButtonStyle lightElevated = ElevatedButton.styleFrom(
    backgroundColor: AppColors.background,
    elevation: 0,
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  );
}
