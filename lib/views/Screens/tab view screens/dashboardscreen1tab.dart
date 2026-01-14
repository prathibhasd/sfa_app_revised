import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';
import '/components/app_icons.dart';
import '../mobileview/dashboard_screen2.dart';
import '../mobileview/report_deviation_sheet.dart';
import 'dashboardscreen2_tab.dart';
import 'report_deviation_tablet.dart';
import '../tour planner/calendar/tourplannertab.dart';

class DashboardTabletScreen extends StatelessWidget {
  const DashboardTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Purple Header Section
          _buildHeaderSection(context),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Daily Plan + Stats Cards Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _dailyPlanCard(context)),
                      const SizedBox(width: 20),
                      Expanded(flex: 1, child: _statsCard()),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Section Title
                  const Text(
                    'Change user profile',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Change user profile to channels you customer connection to Visa.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Feature Grid
                  _featureGrid(),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Bottom Navigation
          _bottomNav(),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: AppColors.darkPurple),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            children: [
              // Top Row: Logo, Customer Logo, Search, Profile
              Row(
                children: [
                  // Pharmit Logo + Name
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/onlyLogo_White.png',
                        height: 40,
                      ),
                      const SizedBox(width: 8),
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

                  const SizedBox(width: 40),

                  // Customer Logo
                  Container(
                    height: 40,
                    width: 140,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.6),
                        width: 1,
                      ),
                    ),
                    child: const Text(
                      'Customer Logo',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ),

                  const Spacer(),

                  // Search Bar
                  Container(
                    width: 300,
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.search, color: Colors.white70, size: 20),
                        SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Search...',
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                color: Colors.white60,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Profile Avatar
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('assets/images/human.jpg'),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Bottom Row: User Name and Online Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Username and Greeting
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'User Name',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Good Afternoon',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),

                  // Online Switch and Status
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
                          activeTrackColor: const Color.fromARGB(
                            255,
                            74,
                            59,
                            100,
                          ),
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: Colors.grey.shade300,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                      const SizedBox(height: 4),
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
                          Icon(Icons.wifi, color: Colors.green, size: 12),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dailyPlanCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Row
          const Text('Daily Plan', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 8),

          // Date + Status Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Dec 20, 2025',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: const [
                  Icon(Icons.check_circle, color: Colors.green, size: 16),
                  SizedBox(width: 6),
                  Text(
                    'Following Tour Plan',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // City Chips
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _LocationChip(label: 'Mumbai'),
              _LocationChip(label: 'Pune'),
              _LocationChip(label: 'Nashik'),
              _LocationChip(label: 'Aurangabad'),
            ],
          ),

          const SizedBox(height: 20),

          // Progress Bar
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '80% plan adherence',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 0.8,
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade300,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DashboardTabletScreen2(),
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
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: AppColors.primary),
                  ),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => const ReportDeviationSheetTablet(),
                    );
                  },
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

  Widget _statsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.darkPurple, Color(0xFF4A3B64)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pending Approvals:',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '12',
            style: TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),
          const Divider(color: Colors.white24, thickness: 1),
          const SizedBox(height: 24),
          const Text(
            'Completed Calls:',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '75',
            style: TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureGrid() {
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
        screen: TourPlannerTab(),
      ),
      FeatureItem(
        id: '3',
        title: 'Call Report',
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
        title: 'Approvals',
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
        crossAxisCount: 5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 12,
        childAspectRatio: 1.8,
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: item.isActive ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 30,
                  height: 30,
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
                const SizedBox(height: 4),
                Text(
                  '${item.id}. ${item.title}',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: item.isActive ? Colors.white : Colors.black87,
                    height: 1.05,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /* Widget _featureGrid() {
    final items = [
      ('1', 'Dashboard', AppIcons.dashboard, true),
      ('2', 'Tour Planner', AppIcons.calendar_month, false),
      ('3', 'Call Report', AppIcons.call, false),
      ('4', 'E-Detailing', AppIcons.desktop_windows, false),
      ('5', 'View DCR', AppIcons.description, false),
      ('6', 'Approvals', AppIcons.check_circle, false),
      ('7', 'Expenses', AppIcons.account_balance_wallet, false),
      ('8', 'Doctor Analysis', AppIcons.analytics, false),
      ('9', 'V-Meet', AppIcons.videocam, false),
      ('10', 'LMS', AppIcons.menu_book, false),
    ];

    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 12, // Reduced from 16 to 12
        childAspectRatio: 1.8, // Increased from 1.6 to 1.8
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final isActive = item.$4;

        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ), // Reduced from 8 to 6
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 30, // Reduced from 32
                height: 30, // Reduced from 32
                decoration: BoxDecoration(
                  color: isActive ? Colors.white24 : AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  item.$3,
                  size: 16, // Reduced from 18
                  color: isActive ? Colors.white : AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 4), // Reduced from 6
              Text(
                '${item.$1}. ${item.$2}',
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5, // Reduced from 11
                  fontWeight: FontWeight.w600,
                  color: isActive ? Colors.white : Colors.black87,
                  height: 1.05, // Reduced from 1.1
                ),
              ),
            ],
          ),
        );
      },
    );
  }*/

  Widget _bottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 40,
      ), // Add horizontal padding
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.center, // Center the navigation items
        children: [
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 600,
              ), // Max width for the nav items
              child: BottomNavigationBar(
                currentIndex: 0,
                backgroundColor: Colors.transparent,
                selectedItemColor: AppColors.primaryDark,
                unselectedItemColor: const Color.fromARGB(255, 130, 123, 123),
                selectedLabelStyle: AppTextStyles.smallLabelSelected,
                unselectedLabelStyle: AppTextStyles.smallLabel,
                type: BottomNavigationBarType.fixed,
                elevation: 0,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(AppIcons.report),
                    label: 'Reports',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(AppIcons.chat),
                    label: 'Calls',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(AppIcons.account_balance_wallet),
                    label: 'Expenses',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(AppIcons.help),
                    label: 'Help',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /* Widget _bottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryDark,
        unselectedItemColor: const Color.fromARGB(255, 130, 123, 123),
        selectedLabelStyle: AppTextStyles.smallLabelSelected,
        unselectedLabelStyle: AppTextStyles.smallLabel,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(AppIcons.report),
            label: 'Reports',
          ),
          BottomNavigationBarItem(icon: Icon(AppIcons.chat), label: 'Calls'),
          BottomNavigationBarItem(
            icon: Icon(AppIcons.account_balance_wallet),
            label: 'Expenses',
          ),
          BottomNavigationBarItem(icon: Icon(AppIcons.help), label: 'Help'),
        ],
      ),
    );
  }*/
}

class _LocationChip extends StatelessWidget {
  final String label;

  const _LocationChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
