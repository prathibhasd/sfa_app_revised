/*import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/app_icons.dart';
import '/views/otp_screens/report_deviation_sheet.dart';
import 'team_daily_plans_page.dart';
import '/views/otp_screens/tab view screens/forgot_mpin_tab.dart';
import 'package:flutter/cupertino.dart';
import '/views/otp_screens/tour planner/tourplannermob.dart';

class DashboardScreen2 extends StatelessWidget {
  const DashboardScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _body(context),
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _body(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        // Fixed Header with Cards
        _buildHeaderSection(context, screenWidth),
        const SizedBox(height: 48),
        // Scrollable Content
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //_sectionTitle(),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _featureGrid(context),
                ),
                // _featureGrid(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderSection(BuildContext context, double screenWidth) {
    return SizedBox(
      height:
          410, // Increased to provide extra space between stats card and feature grid
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Header
          _largeHeader(),

          // Stats Card (Front)
          Positioned(
            top: 200,
            left: 16,
            child: _statsCard(context, screenWidth),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _largeHeader() {
    return Container(
      height: 260,
      padding: const EdgeInsets.fromLTRB(20, 48, 16, 24),
      decoration: const BoxDecoration(color: AppColors.darkPurple),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔝 TOP ROW: Pharmit + Customer Logo + Profile
          Row(
            children: [
              // Pharmit Logo + Name
              Row(
                children: [
                  Image.asset('assets/images/onlyLogo_White.png', height: 40),
                  const SizedBox(width: 6),
                  const Text(
                    'Pharmit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Customer Logo Placeholder
              Container(
                height: 36,
                width: 120,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    style: BorderStyle.solid,
                    width: 1,
                  ),
                ),
                child: const Text(
                  'Customer Logo',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ),

              const Spacer(),

              // Profile Avatar
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/images/human.jpg'),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Username and Greeting stacked tightly
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'User Name',
                    style: AppTextStyles.headerTitle,
                    textHeightBehavior: TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                  ),
                  SizedBox(height: 0),
                  Text(
                    'Good Afternoon',
                    style: AppTextStyles.greeting,
                    textHeightBehavior: TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                  ),
                ],
              ),

              // Right: Switch above the Online indicator (keeps compact spacing)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Switch(
                      value: true,
                      onChanged: (val) {},
                      activeColor: Colors.white,
                      activeTrackColor: const Color.fromARGB(255, 74, 59, 100),
                      inactiveThumbColor: Colors.white,
                      inactiveTrackColor: Colors.grey.shade300,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  const SizedBox(height: 0),
                  Row(
                    children: const [
                      Text(
                        'Online',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.wifi, color: Colors.green, size: 8),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statsCard(BuildContext context, double screenWidth) {
    return Container(
      width: screenWidth * 0.9,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ── Header Row ─────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Daily Plan', style: AppTextStyles.sectionTitle),
            ],
          ),

          const SizedBox(height: 6),

          // ── Date + Status Row ───────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Dec 20, 2025',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),

              Row(
                children: const [
                  Text(
                    'Following Tour Plan',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.check_circle, color: Colors.green, size: 16),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// ── City Chips ─────────────────────────
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                _LocationChip(label: 'Mumbai'),
                SizedBox(width: 8),
                _LocationChip(label: 'Pune'),
                SizedBox(width: 8),
                _LocationChip(label: 'Nashik'),
                SizedBox(width: 8),
                _LocationChip(label: 'Aurangabad'),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// ── Progress Bar ───────────────────────
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: 0.8,
                    minHeight: 8,
                    backgroundColor: Colors.grey.shade300,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                '80%',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// ── Action Buttons ─────────────────────
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 16,
                      ), // 👈 Reduced to 6
                      minimumSize: const Size(0, 32), // 👈 Reduced to 32
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ForgotMpinScreen(),
                        ),
                      );
                    },
                    // onPressed: () {},
                    child: const Text(
                      'Confirm Plan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 12,
                      ), // 👈 Reduced to 6
                      minimumSize: const Size(0, 32), // 👈 Reduced to 32
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => const ReportDeviationSheet(),
                      );
                    },
                    child: const Text(
                      'Report\nDeviation',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                        fontSize: 13,
                        height: 1.1, // 👈 Even tighter line height
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 8,
                      ), // 👈 Reduced to 6
                      minimumSize: const Size(0, 30), // 👈 Reduced to 32
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TeamDailyPlansPage(),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(CupertinoIcons.eye, size: 20),
                        /*  Icon(
                          AppIcons.view_in_ar,
                          size: 18,
                          color: AppColors.primary,
                        ),*/
                        SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            'View Daily\nPlans',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                              fontSize: 13,
                              height: 1.1, // 👈 Tighter line height
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          /* IntrinsicHeight(
            // 👈 makes all children same height automatically
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch, // 👈 stretch to tallest
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      //  padding: const EdgeInsets.symmetric(vertical: 14),
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      minimumSize: const Size(0, 40), // 👈 Set minimum height
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {},
                    child: const Text(
                      'Confirm Plan',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      //padding: const EdgeInsets.symmetric(vertical: 14),
                      //  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      minimumSize: const Size(0, 40), // 👈 Set minimum height
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => const ReportDeviationSheet(),
                      );
                    },
                    /* onPressed: () {
                      _showDeviationDialog(context);
                    },*/
                    // onPressed: () {},
                    child: const Text(
                      'Report Deviation',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary),
                    ),
                  ),
                ),
                const SizedBox(width: 6),

                Flexible(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

                      // padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      minimumSize: const Size(0, 40), // 👈 Set minimum height
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                 
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const TeamDailyPlansPage()));
                    },

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(AppIcons.view_in_ar, size: 16, color: const Color.fromARGB(255, 75, 44, 79)),

                        //),
                        const SizedBox(width: 10), // 👈 spacing from icon to text
                        // Text
                        const Expanded(
                          child: Text(
                            'View Daily Plans',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),*/
        ],
      ),
    );
  }

  Widget _featureGrid(BuildContext context) {
    final items = [
      FeatureItem(
        id: '1',
        title: 'Dashboard',
        icon: AppIcons.dashboard,
        isActive: true,
      ),
      FeatureItem(
        id: '2',
        title: 'Tour Planner',
        icon: AppIcons.calendar_month,
        isActive: false,
        screen: TourPlannerScreen(),
      ),
      FeatureItem(
        id: '3',
        title: 'Call Reports',
        icon: AppIcons.call,
        isActive: false,
      ),
      FeatureItem(
        id: '4',
        title: 'E-Detailing',
        icon: AppIcons.desktop_windows,
        isActive: false,
      ),
      FeatureItem(
        id: '5',
        title: 'View DCR',
        icon: AppIcons.description,
        isActive: false,
      ),
      FeatureItem(
        id: '6',
        title: 'DCR Approvals',
        icon: AppIcons.check_circle,
        isActive: false,
      ),
      FeatureItem(
        id: '7',
        title: 'Expenses',
        icon: AppIcons.account_balance_wallet,
        isActive: false,
      ),
      FeatureItem(
        id: '8',
        title: 'Doctor Analysis',
        icon: AppIcons.analytics,
        isActive: false,
      ),
      FeatureItem(
        id: '9',
        title: 'V-Meet',
        icon: AppIcons.videocam,
        isActive: false,
      ),
      FeatureItem(
        id: '10',
        title: 'LMS',
        icon: AppIcons.menu_book,
        isActive: false,
      ),
    ];

    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.0,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: item.screen == null
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => item.screen!),
                  );
                },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: item.isActive ? AppColors.primary : AppColors.card,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Icon
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: item.isActive
                        ? Colors.white24
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    item.icon,
                    size: 16,
                    color: item.isActive ? Colors.white : AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 6),
                // Text Row
                Row(
                  children: [
                    Text(
                      item.id,
                      style: item.isActive
                          ? AppTextStyles.filterLabelSelected
                          : AppTextStyles.filterLabel,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: item.isActive
                            ? AppTextStyles.toggleLabelSelected
                            : AppTextStyles.toggleLabel,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _bottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        bottom: false,

        child: BottomNavigationBar(
          currentIndex: 0,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primaryDark,
          unselectedItemColor: const Color.fromARGB(255, 130, 123, 123),
          selectedLabelStyle: AppTextStyles.smallLabelSelected,
          unselectedLabelStyle: AppTextStyles.smallLabel,
          type: BottomNavigationBarType.fixed,
          elevation: 0, // Remove default elevation
          // tightened sizes to reduce vertical spacing
          selectedFontSize: 10,
          unselectedFontSize: 9,
          iconSize: 20,

          items: const [
            BottomNavigationBarItem(
              icon: Icon(AppIcons.report),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.event),
              label: 'Events',
            ),
            BottomNavigationBarItem(icon: Icon(AppIcons.chat), label: 'Chat'),
            BottomNavigationBarItem(icon: Icon(AppIcons.help), label: 'Help'),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.notifications),
              label: 'Notification',
            ),
          ],
        ),
      ),
    );
  }
}

void _showViewDailyPlanDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// ── Title ──
                const Text(
                  'View Daily Plan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 16),

                /// ── Deviation (Read-only) ──
                const Text(
                  'Deviation',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                Row(
                  children: [
                    _readonlyCheckbox(
                      label: 'Yes',
                      isChecked: true,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 16),
                    _readonlyCheckbox(
                      label: 'No',
                      isChecked: false,
                      color: Colors.grey,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// ── Areas ──
                const Text(
                  'Areas',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                _areaText('Mumbai', deviated: true),
                _areaText('Pune'),
                _areaText('Nashik'),
                _areaText('Aurangabad'),

                const SizedBox(height: 20),

                /// ── Doctors ──
                const Text(
                  'Doctors',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                _simpleItem('Dr. Sharma'),
                _simpleItem('Dr. Patil'),
                _simpleItem('Dr. Mehta'),

                const SizedBox(height: 20),

                /// ── Stockists ──
                const Text(
                  'Stockists',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                _simpleItem('ABC Pharma'),
                _simpleItem('Health Plus'),
                _simpleItem('Medico Distributors'),

                const SizedBox(height: 24),

                /// ── Close Button ──
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Close',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _simpleItem(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Text(text, style: const TextStyle(color: Colors.black87)),
  );
}

Widget _areaText(String name, {bool deviated = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Text(
      deviated ? '$name (Deviated)' : name,
      style: TextStyle(
        color: deviated ? Colors.red : AppColors.primary,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

Widget _readonlyCheckbox({
  required String label,
  required bool isChecked,
  required Color color,
}) {
  return Row(
    children: [
      Container(
        width: 18,
        height: 18,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: color),
          color: isChecked ? color : Colors.transparent,
        ),
        child: isChecked
            ? const Icon(Icons.check, size: 14, color: Colors.white)
            : null,
      ),
      const SizedBox(width: 6),
      Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    ],
  );
}

void _showDeviationDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String? selectedArea;

      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// ── Title ──
                  const Text(
                    'Report Deviation',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),

                  const SizedBox(height: 12),

                  /// ── Area Options ──
                  _areaRadioTile(
                    title: 'Mumbai',
                    value: 'Mumbai',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),
                  _areaRadioTile(
                    title: 'Pune',
                    value: 'Pune',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),
                  _areaRadioTile(
                    title: 'Nashik',
                    value: 'Nashik',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),
                  _areaRadioTile(
                    title: 'Aurangabad',
                    value: 'Aurangabad',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),

                  const SizedBox(height: 20),

                  /// ── Action Buttons ──
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: selectedArea == null
                              ? null
                              : () {
                                  Navigator.pop(context);
                                  debugPrint('Selected Area: $selectedArea');
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Submit',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget _areaRadioTile({
  required String title,
  required String value,
  required String? groupValue,
  required ValueChanged<String?> onChanged,
}) {
  return RadioListTile<String>(
    title: Text(title),
    value: value,
    groupValue: groupValue,
    activeColor: AppColors.primary,
    contentPadding: EdgeInsets.zero,
    onChanged: onChanged,
  );
}

class _LocationChip extends StatelessWidget {
  final String label;

  const _LocationChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 236, 233, 235),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on, size: 14, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            label, // ✅ FIXED
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color.fromARGB(
                255,
                9,
                9,
                9,
              ), // optional for better contrast
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureItem {
  final String id;
  final String title;
  final IconData icon;
  final bool isActive;
  final Widget? screen;

  const FeatureItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.isActive,
    this.screen,
  });
}*/

import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/app_icons.dart';
import 'report_deviation_sheet.dart';
import 'team_daily_plans_page.dart';
import '../tab view screens/forgot_mpin_tab.dart';
import 'package:flutter/cupertino.dart';
import '../tour planner/calendar/tourplannermob.dart';
import '../tour planner/approvals/my_team_tour_plans.dart';

class DashboardScreen2 extends StatelessWidget {
  const DashboardScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _body(context),
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _body(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Column(
      children: [
        // Scrollable Content - REMOVED Fixed Header
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section (now scrollable)
                _buildHeaderSection(context, screenWidth, isLandscape),
                SizedBox(height: isLandscape ? 20 : 48),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _featureGrid(context, isLandscape),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderSection(
    BuildContext context,
    double screenWidth,
    bool isLandscape,
  ) {
    // Dynamic height based on orientation
    final headerStackHeight = isLandscape ? 320.0 : 410.0;
    final headerHeight = isLandscape ? 200.0 : 260.0;
    final statsCardTop = isLandscape ? 150.0 : 200.0;

    return SizedBox(
      height: headerStackHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Header
          _largeHeader(headerHeight, isLandscape),

          // Stats Card (Front)
          Positioned(
            top: statsCardTop,
            left: 16,
            right: 16,
            child: _statsCard(context, screenWidth, isLandscape),
          ),
        ],
      ),
    );
  }

  Widget _largeHeader(double height, bool isLandscape) {
    return Container(
      height: height,
      padding: EdgeInsets.fromLTRB(20, isLandscape ? 24 : 48, 16, 24),
      decoration: const BoxDecoration(color: AppColors.darkPurple),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔝 TOP ROW: Pharmit + Customer Logo + Profile
          Row(
            children: [
              // Pharmit Logo + Name
              Row(
                children: [
                  Image.asset(
                    'assets/images/onlyLogo_White.png',
                    height: isLandscape ? 32 : 40,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Pharmit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isLandscape ? 18 : 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Customer Logo Placeholder
              Container(
                height: isLandscape ? 30 : 36,
                width: isLandscape ? 100 : 120,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    style: BorderStyle.solid,
                    width: 1,
                  ),
                ),
                child: Text(
                  'Customer Logo',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: isLandscape ? 10 : 12,
                  ),
                ),
              ),

              const Spacer(),

              // Profile Avatar
              CircleAvatar(
                radius: isLandscape ? 16 : 20,
                backgroundImage: const AssetImage('assets/images/human.jpg'),
              ),
            ],
          ),

          SizedBox(height: isLandscape ? 12 : 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Username and Greeting stacked tightly
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'User Name',
                    style: isLandscape
                        ? AppTextStyles.headerTitle.copyWith(fontSize: 20)
                        : AppTextStyles.headerTitle,
                    textHeightBehavior: const TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                  ),
                  const SizedBox(height: 0),
                  Text(
                    'Good Afternoon',
                    style: isLandscape
                        ? AppTextStyles.greeting.copyWith(fontSize: 12)
                        : AppTextStyles.greeting,
                    textHeightBehavior: const TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                  ),
                ],
              ),

              // Right: Switch above the Online indicator
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Transform.scale(
                      scale: isLandscape ? 0.8 : 1.0,
                      child: Switch(
                        value: true,
                        onChanged: (val) {},
                        activeColor: Colors.white,
                        activeTrackColor: const Color.fromARGB(
                          255,
                          74,
                          59,
                          100,
                        ),
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Colors.grey.shade300,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ),
                  const SizedBox(height: 0),
                  Row(
                    children: const [
                      Text(
                        'Online',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.wifi, color: Colors.green, size: 8),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statsCard(
    BuildContext context,
    double screenWidth,
    bool isLandscape,
  ) {
    return Container(
      width: screenWidth - 32,
      padding: EdgeInsets.all(isLandscape ? 12 : 16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ── Header Row ─────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Plan',
                style: isLandscape
                    ? AppTextStyles.sectionTitle.copyWith(fontSize: 14)
                    : AppTextStyles.sectionTitle,
              ),
            ],
          ),

          SizedBox(height: isLandscape ? 4 : 6),

          // ── Date + Status Row ───────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Dec 20, 2025',
                style: TextStyle(
                  fontSize: isLandscape ? 11 : 13,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),

              Row(
                children: [
                  Text(
                    'Following Tour Plan',
                    style: TextStyle(
                      fontSize: isLandscape ? 11 : 13,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.check_circle, color: Colors.green, size: 16),
                ],
              ),
            ],
          ),

          SizedBox(height: isLandscape ? 8 : 14),

          /// ── City Chips ─────────────────────────
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                _LocationChip(label: 'Mumbai'),
                SizedBox(width: 8),
                _LocationChip(label: 'Pune'),
                SizedBox(width: 8),
                _LocationChip(label: 'Nashik'),
                SizedBox(width: 8),
                _LocationChip(label: 'Aurangabad'),
              ],
            ),
          ),

          SizedBox(height: isLandscape ? 10 : 16),

          /// ── Progress Bar ───────────────────────
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: 0.8,
                    minHeight: isLandscape ? 6 : 8,
                    backgroundColor: Colors.grey.shade300,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '80%',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: isLandscape ? 11 : 13,
                ),
              ),
            ],
          ),

          SizedBox(height: isLandscape ? 10 : 18),

          /// ── Action Buttons ─────────────────────
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: isLandscape ? 3 : 4,
                        horizontal: isLandscape ? 12 : 16,
                      ),
                      minimumSize: Size(0, isLandscape ? 28 : 32),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ForgotMpinScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Confirm Plan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: isLandscape ? 12 : 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: isLandscape ? 3 : 4,
                        horizontal: isLandscape ? 8 : 12,
                      ),
                      minimumSize: Size(0, isLandscape ? 28 : 32),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => const ReportDeviationSheet(),
                      );
                    },
                    child: Text(
                      'Report\nDeviation',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                        fontSize: isLandscape ? 11 : 13,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: isLandscape ? 3 : 4,
                        horizontal: isLandscape ? 6 : 8,
                      ),
                      minimumSize: Size(0, isLandscape ? 28 : 30),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TeamDailyPlansPage(),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.eye,
                          size: isLandscape ? 16 : 20,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: isLandscape ? 4 : 6),
                        Flexible(
                          child: Text(
                            'View Daily\nPlans',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                              fontSize: isLandscape ? 11 : 13,
                              height: 1.1,
                            ),
                          ),
                        ),
                      ],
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

  Widget _featureGrid(BuildContext context, bool isLandscape) {
    final items = [
      FeatureItem(
        id: '1',
        title: 'Dashboard',
        icon: AppIcons.dashboard,
        isActive: true,
      ),
      FeatureItem(
        id: '2',
        title: 'Tour Planner',
        icon: AppIcons.calendar_month,
        isActive: false,
        screen: TourPlannerScreen(),
      ),
      FeatureItem(
        id: '3',
        title: 'Call Reports',
        icon: AppIcons.call,
        isActive: false,
      ),
      FeatureItem(
        id: '4',
        title: 'E-Detailing',
        icon: AppIcons.desktop_windows,
        isActive: false,
      ),
      FeatureItem(
        id: '5',
        title: 'View DCR',
        icon: AppIcons.description,
        isActive: false,
      ),
      FeatureItem(
        id: '6',
        title: 'DCR Approvals',
        icon: AppIcons.check_circle,
        isActive: false,
      ),
      FeatureItem(
        id: '7',
        title: 'Expenses',
        icon: AppIcons.account_balance_wallet,
        isActive: false,
      ),
      FeatureItem(
        id: '8',
        title: 'Doctor Analysis',
        icon: AppIcons.analytics,
        isActive: false,
      ),
      FeatureItem(
        id: '9',
        title: 'V-Meet',
        icon: AppIcons.videocam,
        isActive: false,
      ),
      FeatureItem(
        id: '10',
        title: 'LMS',
        icon: AppIcons.menu_book,
        isActive: false,
      ),
      FeatureItem(
        id: '11',
        title: 'Tour Approvals',
        icon: AppIcons.check_circle,
        isActive: false,
        screen: MyTeamTourPlansScreen(),
      ),
    ];

    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isLandscape ? 4 : 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: isLandscape ? 1.5 : 2.0,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: item.screen == null
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => item.screen!),
                  );
                },
          child: Container(
            padding: EdgeInsets.all(isLandscape ? 8 : 10),
            decoration: BoxDecoration(
              color: item.isActive ? AppColors.primary : AppColors.card,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Icon
                Container(
                  width: isLandscape ? 24 : 28,
                  height: isLandscape ? 24 : 28,
                  decoration: BoxDecoration(
                    color: item.isActive
                        ? Colors.white24
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    item.icon,
                    size: isLandscape ? 14 : 16,
                    color: item.isActive ? Colors.white : AppColors.primaryDark,
                  ),
                ),
                SizedBox(height: isLandscape ? 4 : 6),
                // Text Row
                Row(
                  children: [
                    Text(
                      item.id,
                      style:
                          (item.isActive
                                  ? AppTextStyles.filterLabelSelected
                                  : AppTextStyles.filterLabel)
                              .copyWith(fontSize: isLandscape ? 10 : null),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            (item.isActive
                                    ? AppTextStyles.toggleLabelSelected
                                    : AppTextStyles.toggleLabel)
                                .copyWith(fontSize: isLandscape ? 10 : null),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _bottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        bottom: false,
        child: BottomNavigationBar(
          currentIndex: 0,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primaryDark,
          unselectedItemColor: const Color.fromARGB(255, 130, 123, 123),
          selectedLabelStyle: AppTextStyles.smallLabelSelected,
          unselectedLabelStyle: AppTextStyles.smallLabel,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedFontSize: 10,
          unselectedFontSize: 9,
          iconSize: 20,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(AppIcons.report),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.event),
              label: 'Events',
            ),
            BottomNavigationBarItem(icon: Icon(AppIcons.chat), label: 'Chat'),
            BottomNavigationBarItem(icon: Icon(AppIcons.help), label: 'Help'),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.notifications),
              label: 'Notification',
            ),
          ],
        ),
      ),
    );
  }
}

// Keep all helper functions below unchanged
void _showViewDailyPlanDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'View Daily Plan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Deviation',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _readonlyCheckbox(
                      label: 'Yes',
                      isChecked: true,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 16),
                    _readonlyCheckbox(
                      label: 'No',
                      isChecked: false,
                      color: Colors.grey,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'Areas',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                _areaText('Mumbai', deviated: true),
                _areaText('Pune'),
                _areaText('Nashik'),
                _areaText('Aurangabad'),
                const SizedBox(height: 20),
                const Text(
                  'Doctors',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                _simpleItem('Dr. Sharma'),
                _simpleItem('Dr. Patil'),
                _simpleItem('Dr. Mehta'),
                const SizedBox(height: 20),
                const Text(
                  'Stockists',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                _simpleItem('ABC Pharma'),
                _simpleItem('Health Plus'),
                _simpleItem('Medico Distributors'),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Close',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _simpleItem(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Text(text, style: const TextStyle(color: Colors.black87)),
  );
}

Widget _areaText(String name, {bool deviated = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Text(
      deviated ? '$name (Deviated)' : name,
      style: TextStyle(
        color: deviated ? Colors.red : AppColors.primary,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

Widget _readonlyCheckbox({
  required String label,
  required bool isChecked,
  required Color color,
}) {
  return Row(
    children: [
      Container(
        width: 18,
        height: 18,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: color),
          color: isChecked ? color : Colors.transparent,
        ),
        child: isChecked
            ? const Icon(Icons.check, size: 14, color: Colors.white)
            : null,
      ),
      const SizedBox(width: 6),
      Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    ],
  );
}

void _showDeviationDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String? selectedArea;

      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Report Deviation',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  _areaRadioTile(
                    title: 'Mumbai',
                    value: 'Mumbai',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),
                  _areaRadioTile(
                    title: 'Pune',
                    value: 'Pune',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),
                  _areaRadioTile(
                    title: 'Nashik',
                    value: 'Nashik',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),
                  _areaRadioTile(
                    title: 'Aurangabad',
                    value: 'Aurangabad',
                    groupValue: selectedArea,
                    onChanged: (val) => setState(() => selectedArea = val),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: selectedArea == null
                              ? null
                              : () {
                                  Navigator.pop(context);
                                  debugPrint('Selected Area: $selectedArea');
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Submit',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget _areaRadioTile({
  required String title,
  required String value,
  required String? groupValue,
  required ValueChanged<String?> onChanged,
}) {
  return RadioListTile<String>(
    title: Text(title),
    value: value,
    groupValue: groupValue,
    activeColor: AppColors.primary,
    contentPadding: EdgeInsets.zero,
    onChanged: onChanged,
  );
}

class _LocationChip extends StatelessWidget {
  final String label;

  const _LocationChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 236, 233, 235),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on, size: 14, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color.fromARGB(255, 9, 9, 9),
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureItem {
  final String id;
  final String title;
  final IconData icon;
  final bool isActive;
  final Widget? screen;

  const FeatureItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.isActive,
    this.screen,
  });
}
