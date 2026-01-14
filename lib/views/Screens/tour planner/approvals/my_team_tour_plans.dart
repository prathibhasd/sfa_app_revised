import 'package:flutter/material.dart';
import '/components/color.dart';
import 'manage_tour_plans.dart';
import 'tour_details.dart';

class MyTeamTourPlansScreen extends StatefulWidget {
  const MyTeamTourPlansScreen({super.key});

  @override
  State<MyTeamTourPlansScreen> createState() => _MyTeamTourPlansScreenState();
}

class _MyTeamTourPlansScreenState extends State<MyTeamTourPlansScreen> {
  int _selectedFilterIndex = 0;
  final PageController _pageController = PageController(initialPage: 0);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Helper method for responsive font sizing
  double _responsiveFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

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
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: isLandscape ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildManagerCard(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildStatsGrid(context, isLandscape),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildFilterChips(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildTeamMemberList(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildPaginationFooter(context),
            SizedBox(
              height:
                  MediaQuery.of(context).padding.bottom +
                  _responsiveSpacing(context, 16),
            ),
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
        'My Team – Tour Plans',
        style: TextStyle(
          color: Colors.white,
          fontSize: _responsiveFontSize(context, 18),
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: () {},
        ),
        Padding(
          padding: EdgeInsets.only(right: _responsiveSpacing(context, 16)),
          child: IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildManagerCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: _responsiveFontSize(context, 35),
            backgroundColor: AppColors.darkPurple.withOpacity(0.1),
            child: Icon(
              Icons.person,
              size: _responsiveFontSize(context, 30),
              color: AppColors.darkPurple,
            ),
          ),
          SizedBox(width: _responsiveSpacing(context, 12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Manager: Suresh Patel',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 16),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: _responsiveSpacing(context, 4)),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 14),
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                    children: const [
                      TextSpan(text: 'Territory: '),
                      TextSpan(
                        text: 'Karnataka South Region',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, bool isLandscape) {
    final crossAxisCount = isLandscape ? 4 : 2;
    final stats = [
      {
        'label': 'Total Members',
        'value': '8',
        'color': Colors.black87,
        'icon': Icons.people,
      },
      {
        'label': 'Pending',
        'value': '24 tours',
        'color': const Color(0xFFF7931E),
        'icon': Icons.access_time,
      },
      {
        'label': 'This Month',
        'value': '96',
        'color': Colors.black87,
        'icon': Icons.calendar_month,
      },
      {
        'label': 'Performance',
        'value': '92%',
        'color': const Color(0xFF2EAD6D),
        'icon': Icons.trending_up,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: _responsiveSpacing(context, 12),
        mainAxisSpacing: _responsiveSpacing(context, 12),
        childAspectRatio: isLandscape ? 2.5 : 1.8,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        return _StatsCard(
          label: stats[index]['label'] as String,
          value: stats[index]['value'] as String,
          color: stats[index]['color'] as Color,
          icon: stats[index]['icon'] as IconData,
          context: context,
          responsiveFontSize: _responsiveFontSize,
          responsiveSpacing: _responsiveSpacing,
        );
      },
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    final filters = [
      {'label': 'All Team (8)', 'count': 8},
      {'label': 'Pending (5)', 'count': 5},
      {'label': 'Approved (2)', 'count': 2},
      {'label': 'No Plans (1)', 'count': 1},
    ];

    return Row(
      children: [
        // Filter chips
        Expanded(
          child: SizedBox(
            height: _responsiveSpacing(context, 36),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedFilterIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = index;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                      right: _responsiveSpacing(context, 8),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: _responsiveSpacing(context, 16),
                      vertical: _responsiveSpacing(context, 8),
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.darkPurple
                          : const Color(0xFFF2F2F2),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.darkPurple
                            : Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        filters[index]['label'] as String,
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 13),
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF666666),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(width: _responsiveSpacing(context, 8)),
        // Sort dropdown
        GestureDetector(
          onTap: () {
            // Show sort options dropdown
            showModalBottomSheet(
              context: context,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (context) => Container(
                padding: EdgeInsets.all(_responsiveSpacing(context, 20)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Sort By',
                      style: TextStyle(
                        fontSize: _responsiveFontSize(context, 18),
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: _responsiveSpacing(context, 16)),
                    _buildSortOption(context, 'Pending Tours', true),
                    _buildSortOption(context, 'Name (A-Z)', false),
                    _buildSortOption(context, 'Name (Z-A)', false),
                    _buildSortOption(
                      context,
                      'Performance (High to Low)',
                      false,
                    ),
                    _buildSortOption(
                      context,
                      'Performance (Low to High)',
                      false,
                    ),
                    _buildSortOption(
                      context,
                      'This Month (High to Low)',
                      false,
                    ),
                    SizedBox(height: _responsiveSpacing(context, 8)),
                  ],
                ),
              ),
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: _responsiveSpacing(context, 12),
              vertical: _responsiveSpacing(context, 8),
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.grey.shade300, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Sort: Pending Tours',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 13),
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(width: _responsiveSpacing(context, 4)),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: _responsiveFontSize(context, 18),
                  color: Colors.black87,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSortOption(BuildContext context, String label, bool isSelected) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        // Handle sort option selection
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: _responsiveSpacing(context, 12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? AppColors.darkPurple : Colors.black87,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                color: AppColors.darkPurple,
                size: _responsiveFontSize(context, 20),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamMemberList(BuildContext context) {
    final members = [
      {
        'name': 'Rajesh Kumar',
        'id': 'ID: MR-2401',
        'territory': 'Territory: Koramangala Zone',
        'pending': 12,
        'thisMonth': 12,
        'performance': 94,
        'status': 'Pending Approval',
        'statusColor': const Color(0xFFF7931E),
        'lastAction': 'Last submitted: 2 days ago',
        'buttonText': 'Review Tours',
        'buttonType': 'primary',
      },
      {
        'name': 'Priya Sharma',
        'id': 'ID: MR-2402',
        'territory': 'Territory: Indiranagar Zone',
        'pending': 0,
        'thisMonth': 12,
        'performance': 96,
        'status': 'All Approved',
        'statusColor': const Color(0xFF2EAD6D),
        'lastAction': 'Last approved: 1 day ago',
        'buttonText': 'View Tours',
        'buttonType': 'secondary',
      },
      {
        'name': 'Amit Patel',
        'id': 'ID: MR-2403',
        'territory': 'Territory: Whitefield Zone',
        'pending': 8,
        'thisMonth': 12,
        'performance': 88,
        'status': 'Pending Approval',
        'statusColor': const Color(0xFFF7931E),
        'lastAction': 'Last submitted: 3 days ago',
        'buttonText': 'Review Tours',
        'buttonType': 'primary',
      },
      {
        'name': 'Sneha Reddy',
        'id': 'ID: MR-2404',
        'territory': 'Territory: Marathahalli Zone',
        'pending': 0,
        'thisMonth': 12,
        'performance': 91,
        'status': 'All Approved',
        'statusColor': const Color(0xFF2EAD6D),
        'lastAction': 'Last approved: 2 days ago',
        'buttonText': 'View Tours',
        'buttonType': 'secondary',
      },
      {
        'name': 'Vikram Singh',
        'id': 'ID: MR-2405',
        'territory': 'Territory: Electronic City Zone',
        'pending': 4,
        'thisMonth': 12,
        'performance': 85,
        'status': 'Pending Approval',
        'statusColor': const Color(0xFFF7931E),
        'lastAction': 'Last submitted: 1 day ago',
        'buttonText': 'Review Tours',
        'buttonType': 'primary',
      },
      {
        'name': 'Meera Nair',
        'id': 'ID: MR-2406',
        'territory': 'Territory: Bannerghatta Zone',
        'pending': 0,
        'thisMonth': 0,
        'performance': 93,
        'status': 'No Plans Submitted',
        'statusColor': Colors.grey,
        'lastAction': 'Last reminder sent: 5 days ago',
        'buttonText': 'Send Reminder',
        'buttonType': 'secondary',
      },
    ];

    return Column(
      children: members.map((member) {
        return Padding(
          padding: EdgeInsets.only(bottom: _responsiveSpacing(context, 12)),
          child: _TeamMemberCard(
            name: member['name'] as String,
            id: member['id'] as String,
            territory: member['territory'] as String,
            pending: member['pending'] as int,
            thisMonth: member['thisMonth'] as int,
            performance: member['performance'] as int,
            status: member['status'] as String,
            statusColor: member['statusColor'] as Color,
            lastAction: member['lastAction'] as String,
            buttonText: member['buttonText'] as String,
            buttonType: member['buttonType'] as String,
            context: context,
            responsiveFontSize: _responsiveFontSize,
            responsiveSpacing: _responsiveSpacing,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPaginationFooter(BuildContext context) {
    return Center(
      child: Text(
        'Showing 6 of 8 | Page 1 of 2',
        style: TextStyle(
          fontSize: _responsiveFontSize(context, 12),
          color: const Color(0xFF777777),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}

// Stats Card Widget
class _StatsCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final BuildContext context;
  final Function(BuildContext, double) responsiveFontSize;
  final Function(BuildContext, double) responsiveSpacing;

  const _StatsCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
    required this.context,
    required this.responsiveFontSize,
    required this.responsiveSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(responsiveSpacing(context, 12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: responsiveFontSize(context, 18), color: color),
              SizedBox(width: responsiveSpacing(context, 4)),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: responsiveFontSize(context, 12),
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: responsiveSpacing(context, 8)),
          Text(
            value,
            style: TextStyle(
              fontSize: responsiveFontSize(context, 18),
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// Team Member Card Widget
// Team Member Card Widget
// Team Member Card Widget
// Team Member Card Widget
class _TeamMemberCard extends StatelessWidget {
  final String name;
  final String id;
  final String territory;
  final int pending;
  final int thisMonth;
  final int performance;
  final String status;
  final Color statusColor;
  final String lastAction;
  final String buttonText;
  final String buttonType;
  final BuildContext context;
  final Function(BuildContext, double) responsiveFontSize;
  final Function(BuildContext, double) responsiveSpacing;

  const _TeamMemberCard({
    required this.name,
    required this.id,
    required this.territory,
    required this.pending,
    required this.thisMonth,
    required this.performance,
    required this.status,
    required this.statusColor,
    required this.lastAction,
    required this.buttonText,
    required this.buttonType,
    required this.context,
    required this.responsiveFontSize,
    required this.responsiveSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Colored bar positioned absolutely on the left
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 10,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
          ),
          // Main content with left padding to account for the colored bar
          Padding(
            padding: EdgeInsets.only(
              left: 10 + responsiveSpacing(context, 12) as double,
              right: responsiveSpacing(context, 12),
              top: responsiveSpacing(context, 12),
              bottom: responsiveSpacing(context, 12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar and Status Badge Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: responsiveFontSize(context, 22),
                      backgroundColor: AppColors.darkPurple.withOpacity(0.1),
                      child: Icon(
                        Icons.person,
                        size: responsiveFontSize(context, 20),
                        color: AppColors.darkPurple,
                      ),
                    ),
                    SizedBox(height: responsiveSpacing(context, 6)),
                    // Status badge below avatar - filled with white text
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: responsiveSpacing(context, 8),
                        vertical: responsiveSpacing(context, 4),
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: responsiveSpacing(context, 12)),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and ID Row - responsive layout
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final screenWidth = MediaQuery.of(context).size.width;
                          final isBigScreen = screenWidth > 600;

                          if (isBigScreen) {
                            // Big screen: Name and ID in same row
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Name: ',
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            14,
                                          ),
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      TextSpan(
                                        text: name,
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            15,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: responsiveSpacing(context, 12)),
                                Expanded(
                                  child: Text(
                                    id,
                                    style: TextStyle(
                                      fontSize: responsiveFontSize(context, 14),
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            // Small screen: Name and ID in separate rows
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Name: ',
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            14,
                                          ),
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      TextSpan(
                                        text: name,
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            15,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: responsiveSpacing(context, 4)),
                                Text(
                                  id,
                                  style: TextStyle(
                                    fontSize: responsiveFontSize(context, 14),
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            );
                          }
                        },
                      ),
                      SizedBox(height: responsiveSpacing(context, 2)),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              territory,
                              style: TextStyle(
                                fontSize: responsiveFontSize(context, 14),
                                fontWeight: FontWeight.w400,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: responsiveSpacing(context, 8)),
                      // Horizontal divider after territory row
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: Colors.grey.shade300,
                      ),
                      SizedBox(height: responsiveSpacing(context, 8)),
                      Text(
                        'Pending: $pending | This Month: $thisMonth | Performance: $performance%',
                        style: TextStyle(
                          fontSize: responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: responsiveSpacing(context, 6)),
                      // Last Action and Button Row - Responsive layout
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final availableWidth = constraints.maxWidth;
                          // Estimate if button will fit in same row (rough calculation)
                          final estimatedButtonWidth =
                              buttonText.length * 8.0 + 40;
                          final estimatedTextWidth = lastAction.length * 7.0;
                          final shouldStack =
                              (estimatedButtonWidth + estimatedTextWidth) >
                              availableWidth;

                          if (shouldStack) {
                            // Stack vertically when content is too wide
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  lastAction,
                                  style: TextStyle(
                                    fontSize: responsiveFontSize(context, 14),
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: responsiveSpacing(context, 8)),
                                buttonType == 'primary'
                                    ? ElevatedButton(
                                        onPressed: () {
                                          if (buttonText == 'Review Tours') {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const ManageTourPlansScreen(),
                                              ),
                                            );
                                          } else if (buttonText ==
                                              'View Tours') {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const TourDetailsScreen(),
                                              ),
                                            );
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: responsiveSpacing(
                                              context,
                                              12,
                                            ),
                                            vertical: responsiveSpacing(
                                              context,
                                              10,
                                            ),
                                          ),
                                          backgroundColor: const Color(
                                            0xFF3A215E,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          elevation: 0,
                                        ),
                                        child: Text(
                                          buttonText,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: responsiveFontSize(
                                              context,
                                              14,
                                            ),
                                            fontWeight: FontWeight.w400,
                                            color: Colors.white,
                                          ),
                                        ),
                                      )
                                    : OutlinedButton(
                                        onPressed: () {
                                          if (buttonText == 'Review Tours') {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const ManageTourPlansScreen(),
                                              ),
                                            );
                                          } else if (buttonText ==
                                              'View Tours') {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const TourDetailsScreen(),
                                              ),
                                            );
                                          }
                                        },
                                        style: OutlinedButton.styleFrom(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: responsiveSpacing(
                                              context,
                                              12,
                                            ),
                                            vertical: responsiveSpacing(
                                              context,
                                              10,
                                            ),
                                          ),
                                          side: const BorderSide(
                                            color: Color(0xFF3A215E),
                                            width: 1.5,
                                          ),
                                          backgroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          buttonText,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: responsiveFontSize(
                                              context,
                                              14,
                                            ),
                                            fontWeight: FontWeight.w400,
                                            color: const Color(0xFF3A215E),
                                          ),
                                        ),
                                      ),
                              ],
                            );
                          } else {
                            // Keep in row when there's enough space
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    lastAction,
                                    style: TextStyle(
                                      fontSize: responsiveFontSize(context, 14),
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                SizedBox(width: responsiveSpacing(context, 8)),
                                Expanded(
                                  flex: 2,
                                  child: buttonType == 'primary'
                                      ? ElevatedButton(
                                          onPressed: () {
                                            if (buttonText == 'Review Tours') {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      const ManageTourPlansScreen(),
                                                ),
                                              );
                                            } else if (buttonText ==
                                                'View Tours') {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      const TourDetailsScreen(),
                                                ),
                                              );
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: responsiveSpacing(
                                                context,
                                                12,
                                              ),
                                              vertical: responsiveSpacing(
                                                context,
                                                10,
                                              ),
                                            ),
                                            backgroundColor: const Color(
                                              0xFF3A215E,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: Text(
                                            buttonText,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: responsiveFontSize(
                                                context,
                                                14,
                                              ),
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white,
                                            ),
                                            maxLines: 2,
                                            softWrap: true,
                                          ),
                                        )
                                      : OutlinedButton(
                                          onPressed: () {
                                            if (buttonText == 'Review Tours') {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      const ManageTourPlansScreen(),
                                                ),
                                              );
                                            } else if (buttonText ==
                                                'View Tours') {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      const TourDetailsScreen(),
                                                ),
                                              );
                                            }
                                          },
                                          style: OutlinedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: responsiveSpacing(
                                                context,
                                                12,
                                              ),
                                              vertical: responsiveSpacing(
                                                context,
                                                10,
                                              ),
                                            ),
                                            side: const BorderSide(
                                              color: Color(0xFF3A215E),
                                              width: 1.5,
                                            ),
                                            backgroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                          ),
                                          child: Text(
                                            buttonText,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: responsiveFontSize(
                                                context,
                                                14,
                                              ),
                                              fontWeight: FontWeight.w400,
                                              color: const Color(0xFF3A215E),
                                            ),
                                            maxLines: 2,
                                            softWrap: true,
                                          ),
                                        ),
                                ),
                              ],
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
/*class _TeamMemberCard extends StatelessWidget {
  final String name;
  final String id;
  final String territory;
  final int pending;
  final int thisMonth;
  final int performance;
  final String status;
  final Color statusColor;
  final String lastAction;
  final String buttonText;
  final String buttonType;
  final BuildContext context;
  final Function(BuildContext, double) responsiveFontSize;
  final Function(BuildContext, double) responsiveSpacing;

  const _TeamMemberCard({
    required this.name,
    required this.id,
    required this.territory,
    required this.pending,
    required this.thisMonth,
    required this.performance,
    required this.status,
    required this.statusColor,
    required this.lastAction,
    required this.buttonText,
    required this.buttonType,
    required this.context,
    required this.responsiveFontSize,
    required this.responsiveSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Colored bar positioned absolutely on the left
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 10,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
          ),
          // Main content with left padding to account for the colored bar
          Padding(
            padding: EdgeInsets.only(
              left: 10 + responsiveSpacing(context, 12) as double,
              right: responsiveSpacing(context, 12),
              top: responsiveSpacing(context, 12),
              bottom: responsiveSpacing(context, 12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar and Status Badge Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: responsiveFontSize(context, 22),
                      backgroundColor: AppColors.darkPurple.withOpacity(0.1),
                      child: Icon(
                        Icons.person,
                        size: responsiveFontSize(context, 20),
                        color: AppColors.darkPurple,
                      ),
                    ),
                    SizedBox(height: responsiveSpacing(context, 6)),
                    // Status badge below avatar - filled with white text
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: responsiveSpacing(context, 8),
                        vertical: responsiveSpacing(context, 4),
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: responsiveSpacing(context, 12)),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and ID Row - responsive layout
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final screenWidth = MediaQuery.of(context).size.width;
                          final isBigScreen = screenWidth > 600;

                          if (isBigScreen) {
                            // Big screen: Name and ID in same row
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Name: ',
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            14,
                                          ),
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      TextSpan(
                                        text: name,
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            15,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: responsiveSpacing(context, 12)),
                                Expanded(
                                  child: Text(
                                    id,
                                    style: TextStyle(
                                      fontSize: responsiveFontSize(context, 14),
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            // Small screen: Name and ID in separate rows
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Name: ',
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            14,
                                          ),
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      TextSpan(
                                        text: name,
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            15,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: responsiveSpacing(context, 4)),
                                Text(
                                  id,
                                  style: TextStyle(
                                    fontSize: responsiveFontSize(context, 14),
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            );
                          }
                        },
                      ),
                      SizedBox(height: responsiveSpacing(context, 2)),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              territory,
                              style: TextStyle(
                                fontSize: responsiveFontSize(context, 14),
                                fontWeight: FontWeight.w400,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: responsiveSpacing(context, 8)),
                      // Horizontal divider after territory row
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: Colors.grey.shade300,
                      ),
                      SizedBox(height: responsiveSpacing(context, 8)),
                      Text(
                        'Pending: $pending | This Month: $thisMonth | Performance: $performance%',
                        style: TextStyle(
                          fontSize: responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: responsiveSpacing(context, 6)),
                      // Last Action and Button Row - Responsive layout
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final screenWidth = MediaQuery.of(context).size.width;
                          final isVerySmallScreen = screenWidth < 360;

                          if (isVerySmallScreen) {
                            // Very small screens: Stack vertically
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lastAction,
                                  style: TextStyle(
                                    fontSize: responsiveFontSize(context, 14),
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: responsiveSpacing(context, 8)),
                                SizedBox(
                                  width: double.infinity,
                                  child: buttonType == 'primary'
                                      ? ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: responsiveSpacing(
                                                context,
                                                12,
                                              ),
                                              vertical: responsiveSpacing(
                                                context,
                                                8,
                                              ),
                                            ),
                                            backgroundColor: const Color(
                                              0xFF3A215E,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: Text(
                                            buttonText,
                                            style: TextStyle(
                                              fontSize: responsiveFontSize(
                                                context,
                                                14,
                                              ),
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white,
                                            ),
                                          ),
                                        )
                                      : OutlinedButton(
                                          onPressed: () {},
                                          style: OutlinedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: responsiveSpacing(
                                                context,
                                                12,
                                              ),
                                              vertical: responsiveSpacing(
                                                context,
                                                8,
                                              ),
                                            ),
                                            side: const BorderSide(
                                              color: Color(0xFF3A215E),
                                              width: 1.5,
                                            ),
                                            backgroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                          ),
                                          child: Text(
                                            buttonText,
                                            style: TextStyle(
                                              fontSize: responsiveFontSize(
                                                context,
                                                14,
                                              ),
                                              fontWeight: FontWeight.w400,
                                              color: const Color(0xFF3A215E),
                                            ),
                                          ),
                                        ),
                                ),
                              ],
                            );
                          } else {
                            // Normal screens: Keep in row
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    lastAction,
                                    style: TextStyle(
                                      fontSize: responsiveFontSize(context, 14),
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                SizedBox(width: responsiveSpacing(context, 8)),
                                Flexible(
                                  child: buttonType == 'primary'
                                      ? ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: responsiveSpacing(
                                                context,
                                                12,
                                              ),
                                              vertical: responsiveSpacing(
                                                context,
                                                8,
                                              ),
                                            ),
                                            backgroundColor: const Color(
                                              0xFF3A215E,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: Text(
                                            buttonText,
                                            style: TextStyle(
                                              fontSize: responsiveFontSize(
                                                context,
                                                14,
                                              ),
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        )
                                      : OutlinedButton(
                                          onPressed: () {},
                                          style: OutlinedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: responsiveSpacing(
                                                context,
                                                12,
                                              ),
                                              vertical: responsiveSpacing(
                                                context,
                                                8,
                                              ),
                                            ),
                                            side: const BorderSide(
                                              color: Color(0xFF3A215E),
                                              width: 1.5,
                                            ),
                                            backgroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                          ),
                                          child: Text(
                                            buttonText,
                                            style: TextStyle(
                                              fontSize: responsiveFontSize(
                                                context,
                                                14,
                                              ),
                                              fontWeight: FontWeight.w400,
                                              color: const Color(0xFF3A215E),
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                ),
                              ],
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}*/

/*class _TeamMemberCard extends StatelessWidget {
  final String name;
  final String id;
  final String territory;
  final int pending;
  final int thisMonth;
  final int performance;
  final String status;
  final Color statusColor;
  final String lastAction;
  final String buttonText;
  final String buttonType;
  final BuildContext context;
  final Function(BuildContext, double) responsiveFontSize;
  final Function(BuildContext, double) responsiveSpacing;

  const _TeamMemberCard({
    required this.name,
    required this.id,
    required this.territory,
    required this.pending,
    required this.thisMonth,
    required this.performance,
    required this.status,
    required this.statusColor,
    required this.lastAction,
    required this.buttonText,
    required this.buttonType,
    required this.context,
    required this.responsiveFontSize,
    required this.responsiveSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Colored bar positioned absolutely on the left
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 10,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
          ),
          // Main content with left padding to account for the colored bar
          Padding(
            padding: EdgeInsets.only(
              left: 10 + responsiveSpacing(context, 12) as double,
              right: responsiveSpacing(context, 12),
              top: responsiveSpacing(context, 12),
              bottom: responsiveSpacing(context, 12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar and Status Badge Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: responsiveFontSize(context, 22),
                      backgroundColor: AppColors.darkPurple.withOpacity(0.1),
                      child: Icon(
                        Icons.person,
                        size: responsiveFontSize(context, 20),
                        color: AppColors.darkPurple,
                      ),
                    ),
                    SizedBox(height: responsiveSpacing(context, 6)),
                    // Status badge below avatar - filled with white text
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: responsiveSpacing(context, 8),
                        vertical: responsiveSpacing(context, 4),
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: responsiveSpacing(context, 12)),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and ID Row - responsive layout
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final screenWidth = MediaQuery.of(context).size.width;
                          final isBigScreen = screenWidth > 600;

                          if (isBigScreen) {
                            // Big screen: Name and ID in same row
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Name: ',
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            14,
                                          ),
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      TextSpan(
                                        text: name,
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            15,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: responsiveSpacing(context, 12)),
                                Expanded(
                                  child: Text(
                                    id,
                                    style: TextStyle(
                                      fontSize: responsiveFontSize(context, 14),
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            // Small screen: Name and ID in separate rows
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Name: ',
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            14,
                                          ),
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      TextSpan(
                                        text: name,
                                        style: TextStyle(
                                          fontSize: responsiveFontSize(
                                            context,
                                            15,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: responsiveSpacing(context, 4)),
                                Text(
                                  id,
                                  style: TextStyle(
                                    fontSize: responsiveFontSize(context, 14),
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            );
                          }
                        },
                      ),
                      SizedBox(height: responsiveSpacing(context, 2)),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              territory,
                              style: TextStyle(
                                fontSize: responsiveFontSize(context, 14),
                                fontWeight: FontWeight.w400,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: responsiveSpacing(context, 8)),
                      // Horizontal divider after territory row
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: Colors.grey.shade300,
                      ),
                      SizedBox(height: responsiveSpacing(context, 8)),
                      Text(
                        'Pending: $pending | This Month: $thisMonth | Performance: $performance%',
                        style: TextStyle(
                          fontSize: responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: responsiveSpacing(context, 6)),
                      // Last Action and Button Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              lastAction,
                              style: TextStyle(
                                fontSize: responsiveFontSize(context, 14),
                                fontWeight: FontWeight.w400,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          SizedBox(width: responsiveSpacing(context, 8)),
                          // Action button in same row as last action
                          buttonType == 'primary'
                              ? ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: responsiveSpacing(
                                        context,
                                        12,
                                      ),
                                      vertical: responsiveSpacing(context, 8),
                                    ),
                                    backgroundColor: const Color(0xFF3A215E),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Text(
                                    buttonText,
                                    style: TextStyle(
                                      fontSize: responsiveFontSize(context, 14),
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white,
                                    ),
                                  ),
                                )
                              : OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: responsiveSpacing(
                                        context,
                                        12,
                                      ),
                                      vertical: responsiveSpacing(context, 8),
                                    ),
                                    side: const BorderSide(
                                      color: Color(0xFF3A215E),
                                      width: 1.5,
                                    ),
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  child: Text(
                                    buttonText,
                                    style: TextStyle(
                                      fontSize: responsiveFontSize(context, 14),
                                      fontWeight: FontWeight.w400,
                                      color: const Color(0xFF3A215E),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}*/
