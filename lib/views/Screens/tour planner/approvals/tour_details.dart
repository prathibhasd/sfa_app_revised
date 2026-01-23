import 'package:flutter/material.dart';
import '/components/color.dart';

import '../approvals/performance_analytics.dart';
import '../approvals/approve_reject_tours.dart';
import '../approvals/manage_tour_plans.dart';

class TourDetailsScreen extends StatefulWidget {
  const TourDetailsScreen({super.key});

  @override
  State<TourDetailsScreen> createState() => _TourDetailsScreenState();
}

class _TourDetailsScreenState extends State<TourDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Helper method for responsive font sizing
  double _responsiveFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // Base scaling factor
    double scaleFactor = 1.0;

    if (isLandscape) {
      // Landscape mode - scale based on height
      if (screenHeight < 400) {
        scaleFactor = 0.75;
      } else if (screenHeight < 500) {
        scaleFactor = 0.85;
      } else if (screenHeight < 600) {
        scaleFactor = 0.95;
      }
    } else {
      // Portrait mode - scale based on width
      if (screenWidth < 320) {
        scaleFactor = 0.8;
      } else if (screenWidth < 360) {
        scaleFactor = 0.9;
      } else if (screenWidth < 400) {
        scaleFactor = 0.95;
      }
    }

    return baseSize * scaleFactor;
  }

  // Helper method for responsive spacing
  double _responsiveSpacing(BuildContext context, double baseSpacing) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    if (isLandscape && screenHeight < 500) {
      return baseSpacing * 0.7;
    } else if (!isLandscape && screenWidth < 360) {
      return baseSpacing * 0.85;
    }
    return baseSpacing;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      appBar: _buildAppBar(context),
      body: Builder(
        builder: (context) => Column(
          children: [
            // Header Section with Employee Info and Status
            _buildHeaderSection(),
            SizedBox(height: _responsiveSpacing(context, 12)),

            // Tab Bar
            _buildTabBar(),

            // Content Area
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildOverviewTab(),
                  _buildContactsTab(),
                  _buildObjectivesTab(),
                  _buildBudgetTab(),
                ],
              ),
            ),

            // Bottom Action Buttons
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.darkPurple, AppColors.darkPurple],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Tour Plan Details',
        style: TextStyle(
          color: Colors.white,
          fontSize: _responsiveFontSize(context, 18),
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: false,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: _responsiveSpacing(context, 16)),
          child: Center(
            child: Text(
              'Dec 12, 2024',
              style: TextStyle(
                color: Colors.white,
                fontSize: _responsiveFontSize(context, 16),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderSection() {
    return Builder(
      builder: (context) => Container(
        color: Colors.white,
        padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Employee: ',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 14),
                      color: const Color.fromARGB(255, 13, 80, 147),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'Rajesh Kumar | ',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 14),
                      color: const Color.fromARGB(255, 13, 80, 147),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: 'Territory: ',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 14),
                      color: const Color.fromARGB(255, 13, 80, 147),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'Koramangala Zone',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 14),
                      color: const Color.fromARGB(255, 13, 80, 147),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: _responsiveSpacing(context, 8)),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 12),
                vertical: _responsiveSpacing(context, 6),
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE5CC),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Status: Pending Approval',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 13),
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFCC6600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = ['Overview', 'Contacts (8)', 'Objectives', 'Budget'];

    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            tabs.length,
            (index) => _buildTabItem(tabs[index], index),
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem(String label, int index) {
    final isSelected = _selectedTabIndex == index;

    return Builder(
      builder: (context) => GestureDetector(
        onTap: () {
          _tabController.animateTo(index);
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: _responsiveSpacing(context, 20),
            vertical: _responsiveSpacing(context, 16),
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppColors.darkPurple : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 15),
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? AppColors.darkPurple : Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewTab() {
    return Builder(
      builder: (context) => SingleChildScrollView(
        padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTourInformationCard(),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildContactBreakdownCard(),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildRouteMapCard(),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildContactVisitScheduleCard(),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildTourObjectivesCard(),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildAdditionalNotesCard(),
            SizedBox(
              height: _responsiveSpacing(context, 80),
            ), // Space for bottom buttons
          ],
        ),
      ),
    );
  }

  Widget _buildTourInformationCard() {
    return Builder(
      builder: (context) => Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tour Information',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 18),
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkPurple,
                ),
              ),
              SizedBox(height: _responsiveSpacing(context, 16)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoRow(
                          context,
                          'Date:',
                          'Dec 12, 2024 (Friday)',
                        ),
                        SizedBox(height: _responsiveSpacing(context, 12)),
                        _buildInfoRow(
                          context,
                          'Territory:',
                          'Koramangala Zone',
                        ),
                        SizedBox(height: _responsiveSpacing(context, 12)),
                        _buildInfoRow(context, 'Distance:', '24 km'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoRow(context, 'Location:', 'HQ - Bangalore'),
                        SizedBox(height: _responsiveSpacing(context, 12)),
                        _buildInfoRow(
                          context,
                          'Working Hours:',
                          '9:00 AM - 5:30 PM',
                        ),
                        SizedBox(height: _responsiveSpacing(context, 12)),
                        _buildInfoRow(context, 'Budget:', '₹1,200'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: _responsiveFontSize(context, 14),
            color: Colors.black87,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(width: _responsiveSpacing(context, 4)),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  /* Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }*/

  Widget _buildContactBreakdownCard() {
    return Builder(
      builder: (context) => Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Contact Breakdown',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkPurple,
                ),
              ),
              SizedBox(height: _responsiveSpacing(context, 16)),
              Row(
                children: [
                  Expanded(
                    child: _ContactTile(
                      count: 5,
                      label: 'Doctors',
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6B46C1), Color(0xFF9333EA)],
                      ),
                      icon: Icons.medical_services,
                      context: context,
                    ),
                  ),
                  SizedBox(width: _responsiveSpacing(context, 12)),
                  Expanded(
                    child: _ContactTile(
                      count: 2,
                      label: 'Retailers',
                      gradient: const LinearGradient(
                        colors: [Color(0xFF10B981), Color(0xFF059669)],
                      ),
                      icon: Icons.shopping_cart,
                      context: context,
                    ),
                  ),
                  SizedBox(width: _responsiveSpacing(context, 12)),
                  Expanded(
                    child: _ContactTile(
                      count: 1,
                      label: 'Stockists',
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF97316), Color(0xFFEA580C)],
                      ),
                      icon: Icons.inventory_2,
                      context: context,
                    ),
                  ),
                ],
              ),
              SizedBox(height: _responsiveSpacing(context, 16)),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Total Contacts: 8',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 14),
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRouteMapCard() {
    return Builder(
      builder: (context) {
        final markerFontSize = _responsiveFontSize(context, 8);
        final pinFontSize = _responsiveFontSize(context, 10);
        final outerContext = context;

        return Card(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Route Map',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 16),
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkPurple,
                  ),
                ),
                SizedBox(height: _responsiveSpacing(context, 16)),
                LayoutBuilder(
                  builder: (innerContext, constraints) {
                    final mapWidth = constraints.maxWidth;
                    final mapHeight = 200.0;

                    return Container(
                      height: mapHeight,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Stack(
                        children: [
                          // Route line
                          CustomPaint(
                            painter: _RoutePainter(mapWidth: mapWidth),
                            child: SizedBox(width: mapWidth, height: mapHeight),
                          ),
                          // Start marker
                          Positioned(
                            left: 20,
                            top: 20,
                            child: Container(
                              padding: EdgeInsets.all(
                                _responsiveSpacing(outerContext, 6),
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Text(
                                'Start',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: markerFontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          // End marker
                          Positioned(
                            right: 20,
                            bottom: 20,
                            child: Container(
                              padding: EdgeInsets.all(
                                _responsiveSpacing(outerContext, 6),
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Text(
                                'End',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: markerFontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          // Numbered pins
                          ...List.generate(8, (index) {
                            final positions = [
                              Offset(20, mapHeight * 0.45), // Start (hidden)
                              Offset(mapWidth * 0.15, mapHeight * 0.30),
                              Offset(mapWidth * 0.30, mapHeight * 0.55),
                              Offset(mapWidth * 0.45, mapHeight * 0.30),
                              Offset(mapWidth * 0.60, mapHeight * 0.55),
                              Offset(mapWidth * 0.75, mapHeight * 0.30),
                              Offset(mapWidth * 0.90, mapHeight * 0.55),
                              Offset(
                                mapWidth - 40,
                                mapHeight * 0.45,
                              ), // End (hidden)
                            ];

                            if (index == 0 || index == 7)
                              return const SizedBox.shrink();
                            return Positioned(
                              left: positions[index].dx,
                              top: positions[index].dy,
                              child: Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    '${index + 1}',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: pinFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContactVisitScheduleCard() {
    final scheduleItems = [
      {'time': '9:00 AM', 'name': 'Dr. Amit Sharma', 'type': 'Cardiologist'},
      {'time': '10:30 AM', 'name': 'Dr. Priya Reddy', 'type': 'Pediatrician'},
      {'time': '12:00 PM', 'name': 'MedPlus Pharmacy', 'type': 'Retailer'},
      {'time': '1:30 PM', 'name': 'Dr. Suresh Kumar', 'type': 'GP'},
      {'time': '3:00 PM', 'name': 'Apollo Pharmacy', 'type': 'Retailer'},
      {'time': '4:00 PM', 'name': 'Wholesale Medicals', 'type': 'Stockist'},
    ];

    return Builder(
      builder: (context) => Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Contact Visit Schedule',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 16),
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkPurple,
                ),
              ),
              SizedBox(height: _responsiveSpacing(context, 16)),
              ...List.generate(
                scheduleItems.length,
                (index) => _TimelineItem(
                  time: scheduleItems[index]['time']!,
                  name: scheduleItems[index]['name']!,
                  type: scheduleItems[index]['type']!,
                  isLast: index == scheduleItems.length - 1,
                  context: context,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTourObjectivesCard() {
    final objectives = [
      'Introduce new product X',
      'Collect feedback on campaign',
      'Renew contracts with stockists',
      'Identify potential new leads',
    ];

    return Builder(
      builder: (context) => Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tour Objectives',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 16),
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkPurple,
                ),
              ),
              SizedBox(height: _responsiveSpacing(context, 16)),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: objectives.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 🔹 2 per row
                  crossAxisSpacing: _responsiveSpacing(context, 12),
                  mainAxisSpacing: _responsiveSpacing(context, 12),
                  childAspectRatio: 4.5, // 🔹 controls row height
                ),
                itemBuilder: (context, index) {
                  final iconSize = _responsiveFontSize(context, 14);
                  final checkBoxSize = iconSize + 8;
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: checkBoxSize,
                        height: checkBoxSize,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 246, 248, 246),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: Color.fromARGB(255, 27, 125, 7),
                          ),
                        ),
                        child: Icon(
                          Icons.check,
                          color: Color.fromARGB(255, 27, 125, 7),
                          size: iconSize,
                        ),
                      ),
                      SizedBox(width: _responsiveSpacing(context, 8)),
                      Expanded(
                        child: Text(
                          objectives[index],
                          style: TextStyle(
                            fontSize: _responsiveFontSize(context, 14),
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdditionalNotesCard() {
    return Builder(
      builder: (context) => Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Additional Notes',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 16),
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkPurple,
                ),
              ),
              SizedBox(height: _responsiveSpacing(context, 12)),
              Text(
                'Focus on promoting new cardiovascular product line. Priority contacts: Dr. Amit Sharma and Wholesale Medicals.',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  color: Colors.black87,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactsTab() {
    return const Center(child: Text('Contacts Tab Content'));
  }

  Widget _buildObjectivesTab() {
    return _buildTourObjectivesCard();
  }

  Widget _buildBudgetTab() {
    return const Center(child: Text('Budget Tab Content'));
  }

  Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: _responsiveSpacing(context, 16),
        right: _responsiveSpacing(context, 16),
        top: _responsiveSpacing(context, 12),
        bottom:
            MediaQuery.of(context).padding.bottom +
            _responsiveSpacing(context, 12),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Wrap(
        spacing: _responsiveSpacing(context, 12),
        runSpacing: _responsiveSpacing(context, 8),
        alignment: WrapAlignment.spaceBetween,
        children: [
          /// View Performance
          OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PerformanceAnalyticsScreen()),
              );
            },
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 18),
                vertical: _responsiveSpacing(context, 14),
              ),
              side: const BorderSide(color: AppColors.darkPurple, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'View Performance',
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: AppColors.darkPurple,
              ),
            ),
          ),

          /// Reject Tour
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 18),
                vertical: _responsiveSpacing(context, 14),
              ),
              side: const BorderSide(color: Colors.red, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Reject Tour',
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: Colors.red,
              ),
            ),
          ),

          /// Approve Tour
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ApproveRejectToursScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 20),
                vertical: _responsiveSpacing(context, 14),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Text(
              'Approve Tour',
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /* Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: _responsiveSpacing(context, 16),
        right: _responsiveSpacing(context, 16),
        top: _responsiveSpacing(context, 12),
        bottom:
            MediaQuery.of(context).padding.bottom +
            _responsiveSpacing(context, 12),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          /// View Performance
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PerformanceAnalyticsScreen(),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: _responsiveSpacing(context, 16),
                  vertical: _responsiveSpacing(context, 14),
                ),
                side: const BorderSide(color: AppColors.darkPurple, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'View Performance',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkPurple,
                ),
              ),
            ),
          ),

          SizedBox(width: _responsiveSpacing(context, 8)),

          /// Reject Tour
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                /* Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ManageTourPlansScreen()),
                );*/
              },
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: _responsiveSpacing(context, 16),
                  vertical: _responsiveSpacing(context, 14),
                ),
                side: const BorderSide(color: Colors.red, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Reject Tour',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ),
          ),

          SizedBox(width: _responsiveSpacing(context, 8)),

          /// Approve Tour
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ApproveRejectToursScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(
                  horizontal: _responsiveSpacing(context, 18),
                  vertical: _responsiveSpacing(context, 14),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text(
                'Approve Tour',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }*/

  /*Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),

      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                fit: FlexFit.loose,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PerformanceAnalyticsScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: _responsiveSpacing(context, 14),
                      vertical: _responsiveSpacing(context, 14),
                    ),
                    side: const BorderSide(
                      color: AppColors.darkPurple,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'View Performance',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                    style: TextStyle(
                      color: AppColors.darkPurple,
                      fontWeight: FontWeight.w600,
                      fontSize: _responsiveFontSize(context, 14),
                    ),
                  ),
                ),
              ),

              SizedBox(width: _responsiveSpacing(context, 12)),

              Flexible(
                fit: FlexFit.loose,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ManageTourPlansScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: _responsiveSpacing(context, 14),
                      vertical: _responsiveSpacing(context, 14),
                    ),
                    side: const BorderSide(color: Colors.red, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Reject Tour',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: _responsiveFontSize(context, 14),
                    ),
                  ),
                ),
              ),

              SizedBox(width: _responsiveSpacing(context, 12)),

              Flexible(
                fit: FlexFit.loose,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ApproveRejectToursScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(
                      horizontal: _responsiveSpacing(context, 16),
                      vertical: _responsiveSpacing(context, 14),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Approve Tour',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: _responsiveFontSize(context, 14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

    
    );
  }*/
}

// Contact Tile Widget

class _ContactTile extends StatelessWidget {
  final int count;
  final String label;
  final LinearGradient gradient;
  final IconData icon;
  final BuildContext context;

  const _ContactTile({
    required this.count,
    required this.label,
    required this.gradient,
    required this.icon,
    required this.context,
  });

  double _responsiveFontSize(double baseSize) {
    final screenWidth = MediaQuery.of(this.context).size.width;
    final screenHeight = MediaQuery.of(this.context).size.height;
    final isLandscape =
        MediaQuery.of(this.context).orientation == Orientation.landscape;

    double scaleFactor = 1.0;

    if (isLandscape) {
      if (screenHeight < 400) {
        scaleFactor = 0.75;
      } else if (screenHeight < 500) {
        scaleFactor = 0.85;
      } else if (screenHeight < 600) {
        scaleFactor = 0.95;
      }
    } else {
      if (screenWidth < 320) {
        scaleFactor = 0.8;
      } else if (screenWidth < 360) {
        scaleFactor = 0.9;
      } else if (screenWidth < 400) {
        scaleFactor = 0.95;
      }
    }

    return baseSize * scaleFactor;
  }

  double _responsiveSpacing(double baseSpacing) {
    final screenWidth = MediaQuery.of(this.context).size.width;
    final screenHeight = MediaQuery.of(this.context).size.height;
    final isLandscape =
        MediaQuery.of(this.context).orientation == Orientation.landscape;

    if (isLandscape && screenHeight < 500) {
      return baseSpacing * 0.7;
    } else if (!isLandscape && screenWidth < 360) {
      return baseSpacing * 0.85;
    }
    return baseSpacing;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: _responsiveSpacing(12),
        horizontal: _responsiveSpacing(12),
      ),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🔹 First row: Icon
          Icon(icon, color: Colors.white, size: _responsiveFontSize(24)),

          SizedBox(height: _responsiveSpacing(6)),

          // 🔹 Second row: Label + Count
          Text(
            '$label: $count',
            style: TextStyle(
              color: Colors.white,
              fontSize: _responsiveFontSize(14),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/*class _ContactTile extends StatelessWidget {
  final int count;
  final String label;
  final LinearGradient gradient;
  final IconData icon;

  const _ContactTile({
    required this.count,
    required this.label,
    required this.gradient,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(
            '$count',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}*/

// Timeline Item Widget
class _TimelineItem extends StatelessWidget {
  final String time;
  final String name;
  final String type;
  final bool isLast;
  final BuildContext context;

  const _TimelineItem({
    required this.time,
    required this.name,
    required this.type,
    required this.isLast,
    required this.context,
  });

  double _responsiveFontSize(double baseSize) {
    final screenWidth = MediaQuery.of(this.context).size.width;
    final screenHeight = MediaQuery.of(this.context).size.height;
    final isLandscape =
        MediaQuery.of(this.context).orientation == Orientation.landscape;

    double scaleFactor = 1.0;

    if (isLandscape) {
      if (screenHeight < 400) {
        scaleFactor = 0.75;
      } else if (screenHeight < 500) {
        scaleFactor = 0.85;
      } else if (screenHeight < 600) {
        scaleFactor = 0.95;
      }
    } else {
      if (screenWidth < 320) {
        scaleFactor = 0.8;
      } else if (screenWidth < 360) {
        scaleFactor = 0.9;
      } else if (screenWidth < 400) {
        scaleFactor = 0.95;
      }
    }

    return baseSize * scaleFactor;
  }

  double _responsiveSpacing(double baseSpacing) {
    final screenWidth = MediaQuery.of(this.context).size.width;
    final screenHeight = MediaQuery.of(this.context).size.height;
    final isLandscape =
        MediaQuery.of(this.context).orientation == Orientation.landscape;

    if (isLandscape && screenHeight < 500) {
      return baseSpacing * 0.7;
    } else if (!isLandscape && screenWidth < 360) {
      return baseSpacing * 0.85;
    }
    return baseSpacing;
  }

  @override
  Widget build(BuildContext context) {
    final fontSize = _responsiveFontSize(14);
    final spacing = _responsiveSpacing(12);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline indicator
        Column(
          children: [
            Container(
              width: _responsiveFontSize(12),
              height: _responsiveFontSize(12),
              decoration: BoxDecoration(
                color: AppColors.darkPurple,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: _responsiveSpacing(32),
                color: Colors.grey.shade300,
              ),
          ],
        ),
        SizedBox(width: spacing),

        // Single row text
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: spacing),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: fontSize,
                  color: Colors.black87,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    text: '$time - ',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                      fontSize: fontSize,
                    ),
                  ),
                  TextSpan(
                    text: name,
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                      fontSize: fontSize,
                    ),
                  ),
                  TextSpan(
                    text: ' ($type)',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                      fontSize: fontSize,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/*class _TimelineItem extends StatelessWidget {
  final String time;
  final String name;
  final String type;
  final bool isLast;

  const _TimelineItem({
    required this.time,
    required this.name,
    required this.type,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.darkPurple,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
            if (!isLast)
              Container(width: 2, height: 50, color: Colors.grey.shade300),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '($type)',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}*/
// Route Painter for drawing the route line
class _RoutePainter extends CustomPainter {
  final double mapWidth;

  _RoutePainter({required this.mapWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(20, 20);
    path.lineTo(mapWidth * 0.15, 40);
    path.lineTo(mapWidth * 0.3, 60);
    path.lineTo(mapWidth * 0.45, 80);
    path.lineTo(mapWidth * 0.6, 100);
    path.lineTo(mapWidth * 0.75, 120);
    path.lineTo(mapWidth * 0.9, 140);
    path.lineTo(mapWidth - 40, 160);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
