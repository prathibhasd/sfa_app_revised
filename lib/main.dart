import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:device_preview/device_preview.dart';

//import 'login.dart';
import 'views/Screens/mobileview/otp_verify_screen.dart';
import 'views/Screens/mobileview/set_mpin_screen.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'views/Screens/mobileview/mpin_login_screen.dart';
import 'views/Screens/mobileview/reset_mpin.dart';
import 'views/Screens/mobileview/forgot_mpin_screen.dart';
import 'views/Screens/mobileview/dashboard_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'views/Screens/tab view screens/tabscreen1.dart';
import 'views/Screens/tab view screens/set_mpin_tab.dart';
//import 'views/otp_screens/report_deviation_tablet.dart';
import 'views/Screens/testing/mascot_intro_screen.dart';
import 'views/Screens/tab view screens/report_deviation_tablet.dart';
import 'views/Screens/tour planner/calendar/tourplannermob.dart';
import 'views/Screens/tour planner/calendar/tourplannertab.dart';
import 'views/Screens/tour planner/timeline/tourplannertimeline.dart';
import 'views/Screens/tour planner/timeline/tourplannertimelinemob.dart';
import 'views/Screens/tab view screens/report_deviation_tablet.dart';
import 'views/Screens/mobileview/report_deviation_sheet.dart';
import 'views/Screens/mobileview/dashboard_screen2.dart';
import 'views/Screens/tour planner/location/locationmob.dart';
import 'views/Screens/tour planner/ex_hq/ex_hq_mob.dart';
import 'views/Screens/tour planner/contact/select_contacts_screen.dart';
import 'views/Screens/tour planner/os_cities/select_os_cities_screen.dart';
import 'views/Screens/tour planner/success/success_screen.dart';
import 'views/Screens/tour planner/summary/tour_summary_screen.dart';
import 'views/Screens/tour planner/contact/select_contact_tab.dart';
import 'views/Screens/tour planner/ex_hq/select_ex_hq_cities_tablet.dart';
import 'views/Screens/tour planner/location/select_location_tablet.dart';
import 'views/Screens/tour planner/os_cities/select_os_cities_tablet_screen.dart';
import 'views/Screens/tour planner/success/tour_confirmation_screen.dart';
import 'views/Screens/tour planner/summary/tour_summary_tablet_screen.dart';
import 'views/Screens/testing/testdashboard.dart';
import 'views/Screens/tour planner/approvals/tour_details.dart';
import 'views/Screens/tour planner/approvals/my_team_tour_plans.dart';
import 'views/Screens/tour planner/approvals/manage_tour_plans.dart';
import 'views/Screens/tour planner/approvals/approve_reject_tours.dart';
import 'views/Screens/tour planner/approvals/performance_analytics.dart';
import 'views/Screens/tour planner/daytype/select_day_type_screen.dart';
import 'views/Screens/tour planner/workingday/working_day_location_screen.dart';
import 'views/Screens/tour planner/leave/leave_type_screen.dart';
import 'views/Screens/tour planner/nonworking/non_working_day_screen.dart';
import 'views/Screens/tour planner/daytype/select_day_type_tablet.dart';
import 'views/Screens/tour planner/leave/leave_type_tablet.dart';
import 'views/Screens/tour planner/nonworking/non_working_day_tablet.dart';
import 'views/Screens/tour planner/workingday/working_day_location_tablet.dart';

/*void main() {
  runApp(
    DevicePreview(
      enabled: true, // 🔹 set false in production
      builder: (context) => const MyApp(),
    ),
  );
}*/
/*void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // only in debug
      builder: (context) => const MyApp(),
    ),
  );
}*/
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    DevicePreview(enabled: !kReleaseMode, builder: (context) => const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pharmit',

      /// 🔹 Device Preview configs
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      /// 🔹 Global Theme
      theme: ThemeData(
        fontFamily: GoogleFonts.poppins().fontFamily, // 👈 IMPORTANT
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),

      /* theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),*/

      /// 🔹 Home Scr
      //home: const MascotIntroScreen(),
      //
      home: const OtpVerifyScreen(),
      //home: const SetMpinScreen(),
      // home: MpinLoginScreen(),
      //home: const ResetMpinScreen(),
      //home: const ForgotMpinScreen(),
      // home: const DashboardScreen(),
      //home: const DashboardScreen2(),

      // home: PharmitTabletScreen(),
      //home: SetMpinTab(),
      //home: ReportDeviationSheetTablet(),
      //  home: ReportDeviationSheet(),
      //home: TourPlannerTab(),
      // home: TourPlannerScreen(),
      //home: TourPlannerTimeline(),
      //home: TourPlannerTimelineMob(),
      //home: LocationSelectionScreen(),
      //home: SelectExHqCitiesScreen(),
      //home: SelectContactsScreen(),
      //home: SelectOSCitiesScreen(),
      //home: SuccessScreen(),
      // home: TourSummaryScreen(),
      // home: SelectContactsTabletScreen(), //completd
      //home: SelectExHqCitiesTabletScreen(),
      //home: SelectOsCitiesTabletScreen(),
      // home: TourConfirmationScreen(), //completed
      //home: TourSummaryTabletScreen(), //pending
      // home: SelectLocationTablet(),
      // home: TourDetailsScreen(),
      // home: MyTeamTourPlansScreen(),
      //home: ManageTourPlansScreen(),
      //home: ApproveRejectToursScreen(),
      //home: PerformanceAnalyticsScreen(),
      //home: SelectDayTypeScreen(),
      // home: WorkingDayLocationScreen(),
      // home: LeaveTypeScreen(),
      // home: NonWorkingDayScreen(),
      // home: SelectDayTypeTablet(),
      //home: LeaveTypeTablet(),
      //home: NonWorkingDayTablet(),
      //home: WorkingDayLocationTablet(),
    );
  }
}
