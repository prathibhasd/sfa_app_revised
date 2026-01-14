/*import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/app_icons.dart';
import '/views/otp_screens/dashboard_screen2.dart';
import '/views/otp_screens/report_deviation_sheet.dart';
import '/views/otp_screens/tour planner/tourplannermob.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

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
        const SizedBox(height: 20),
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
          420, // Increased to provide extra space between stats card and feature grid
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Header
          _largeHeader(),

          // Stats Card (Front)
          Positioned(
            top: 190,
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
          /// // ── Title Row ───────────────────────────────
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
          /* Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _LocationChip(label: 'Mumbai'),
              _LocationChip(label: 'Pune'),
              _LocationChip(label: 'Nashik'),
              _LocationChip(label: 'Aurangabad'),
            ],
          ),*/
          /// ── City Chips (Single Row, Scrollable) ─────────────────────────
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
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardScreen2(),
                      ),
                    );
                  },
                  child: const Text(
                    'Confirm Plan',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => const ReportDeviationSheet(),
                    );
                  },

                  /*onPressed: () {
                    _showDeviationDialog(context);
                  },*/

                  // onPressed: () {},
                  child: const Text(
                    'Report Deviation',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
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
    return BottomNavigationBar(
      currentIndex: 0,
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primaryDark,
      unselectedItemColor: const Color.fromARGB(255, 130, 123, 123),
      selectedLabelStyle: AppTextStyles.smallLabelSelected,
      unselectedLabelStyle: AppTextStyles.smallLabel,

      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(AppIcons.report), label: 'Reports'),
        BottomNavigationBarItem(icon: Icon(AppIcons.event), label: 'Events'),
        BottomNavigationBarItem(icon: Icon(AppIcons.chat), label: 'chat'),
        BottomNavigationBarItem(icon: Icon(AppIcons.help), label: 'Help'),
        BottomNavigationBarItem(
          icon: Icon(AppIcons.notifications),
          label: 'notification',
        ),
      ],
    );
  }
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

void _showDeviationBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      String? selectedArea;

      return StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ── Drag Handle ──
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                /// ── Title ──
                const Text(
                  'Report Deviation',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 12),

                /// ── Area List ──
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
                                // TODO: handle submit logic
                                debugPrint('Selected Area: $selectedArea');
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Submit'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
              ],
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
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
    value: value,
    groupValue: groupValue,
    onChanged: onChanged,
    activeColor: AppColors.primary, // 🎨 Purple radio
    contentPadding: EdgeInsets.zero,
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
import 'dashboard_screen2.dart';
import 'report_deviation_sheet.dart';
import '../tour planner/calendar/tourplannermob.dart';
import '../tour planner/approvals/tour_details.dart';
import '../tour planner/approvals/my_team_tour_plans.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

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
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _featureGrid(context),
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
    final headerStackHeight = isLandscape ? 320.0 : 420.0;
    final headerHeight = isLandscape ? 200.0 : 260.0;
    final statsCardTop = isLandscape ? 150.0 : 190.0;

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
          // Header Row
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

          // Date + Status Row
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

          // City Chips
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

          // Progress Bar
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

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: isLandscape ? 8 : 12,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardScreen2(),
                      ),
                    );
                  },
                  child: Text(
                    'Confirm Plan',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: isLandscape ? 12 : 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: isLandscape ? 8 : 12,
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
                    'Report Deviation',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isLandscape ? 12 : 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureGrid(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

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
        screen: TourDetailsScreen(),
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
        crossAxisCount: isLandscape ? 4 : 2, // More columns in landscape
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
    return BottomNavigationBar(
      currentIndex: 0,
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primaryDark,
      unselectedItemColor: const Color.fromARGB(255, 130, 123, 123),
      selectedLabelStyle: AppTextStyles.smallLabelSelected,
      unselectedLabelStyle: AppTextStyles.smallLabel,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(AppIcons.report), label: 'Reports'),
        BottomNavigationBarItem(icon: Icon(AppIcons.event), label: 'Events'),
        BottomNavigationBarItem(icon: Icon(AppIcons.chat), label: 'chat'),
        BottomNavigationBarItem(icon: Icon(AppIcons.help), label: 'Help'),
        BottomNavigationBarItem(
          icon: Icon(AppIcons.notifications),
          label: 'notification',
        ),
      ],
    );
  }
}

// Keep all the helper functions below unchanged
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

void _showDeviationBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      String? selectedArea;

      return StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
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
                        child: const Text('Submit'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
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
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
    value: value,
    groupValue: groupValue,
    onChanged: onChanged,
    activeColor: AppColors.primary,
    contentPadding: EdgeInsets.zero,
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
