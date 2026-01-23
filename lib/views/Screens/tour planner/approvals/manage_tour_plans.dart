import 'package:flutter/material.dart';
import '/components/color.dart';

import 'my_team_tour_plans.dart';

class ManageTourPlansScreen extends StatefulWidget {
  const ManageTourPlansScreen({super.key});

  @override
  State<ManageTourPlansScreen> createState() => _ManageTourPlansScreenState();
}

class _ManageTourPlansScreenState extends State<ManageTourPlansScreen> {
  int _selectedFilterIndex = 0;
  bool _isListView = true; // true for List, false for Calendar
  Set<int> _selectedTourIndices = {};
  DateTime _currentMonth = DateTime(2024, 12, 1);

  // Helper method for responsive font sizing
  double _responsiveFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // Base width for scaling
    const baseWidth = 375.0;
    double scaleFactor = screenWidth / baseWidth;

    // Adjust for landscape
    if (isLandscape) {
      scaleFactor *= 0.9; // Slightly smaller in landscape
      if (screenHeight < 400) {
        scaleFactor *= 0.75;
      } else if (screenHeight < 500) {
        scaleFactor *= 0.85;
      }
    } else {
      // Portrait adjustments
      if (screenWidth < 320) {
        scaleFactor = 0.85;
      } else if (screenWidth < 360) {
        scaleFactor = 0.9;
      } else if (screenWidth < 400) {
        scaleFactor = 0.95;
      }
    }

    return (baseSize * scaleFactor).clamp(10.0, baseSize * 1.2);
  }

  // Helper method for responsive spacing
  double _responsiveSpacing(BuildContext context, double baseSpacing) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    if (isLandscape && screenHeight < 500) {
      return baseSpacing * 0.7;
    } else if (!isLandscape && MediaQuery.of(context).size.width < 360) {
      return baseSpacing * 0.85;
    }
    return baseSpacing;
  }

  void _toggleTourSelection(int index) {
    setState(() {
      if (_selectedTourIndices.contains(index)) {
        _selectedTourIndices.remove(index);
      } else {
        _selectedTourIndices.add(index);
      }
    });
  }

  void _selectAllTours() {
    setState(() {
      if (_selectedTourIndices.length == _tourPlans.length) {
        _selectedTourIndices.clear();
      } else {
        _selectedTourIndices = {for (var i = 0; i < _tourPlans.length; i++) i};
      }
    });
  }

  void _navigateMonth(bool isNext) {
    setState(() {
      if (isNext) {
        _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
      } else {
        _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
      }
    });
  }

  // Tour plans data
  final List<Map<String, dynamic>> _tourPlans = [
    {
      'date': DateTime(2024, 12, 4),
      'dayOfWeek': 'Thu',
      'location': 'HQ Bangalore',
      'contacts': 8,
      'status': 'Pending',
      'color': const Color(0xFF6A3DB8), // Purple
    },
    {
      'date': DateTime(2024, 12, 5),
      'dayOfWeek': 'Fri',
      'location': 'HQ Bangalore',
      'contacts': 6,
      'status': 'Pending',
      'color': const Color(0xFF6A3DB8), // Purple
    },
    {
      'date': DateTime(2024, 12, 8),
      'dayOfWeek': 'Mon',
      'location': 'HQ Bangalore',
      'contacts': 7,
      'status': 'Pending',
      'color': const Color(0xFF6A3DB8), // Purple
    },
    {
      'date': DateTime(2024, 12, 12),
      'dayOfWeek': 'Fri',
      'location': 'HQ Bangalore',
      'contacts': 8,
      'status': 'Pending',
      'color': const Color(0xFF6A3DB8), // Purple
    },
    {
      'date': DateTime(2024, 12, 15),
      'dayOfWeek': 'Mon',
      'location': 'HQ Bangalore',
      'contacts': 6,
      'status': 'Pending',
      'color': const Color(0xFF6A3DB8), // Purple
    },
    {
      'date': DateTime(2024, 12, 18),
      'dayOfWeek': 'Thu',
      'location': 'Ex HQ Tumkur',
      'contacts': 5,
      'status': 'Pending',
      'color': Colors.blue, // Blue
    },
    {
      'date': DateTime(2024, 12, 20),
      'dayOfWeek': 'Sat',
      'location': 'OS Mysore',
      'contacts': 5,
      'status': 'Pending',
      'color': Colors.orange, // Orange
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final appBarHeight = isLandscape ? 48.0 : 56.0;

    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      appBar: _buildAppBar(context, appBarHeight),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: _responsiveSpacing(context, 12)),
                  _buildUserSummaryCard(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildMonthNavigation(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildFilterChips(context),
                  SizedBox(height: _responsiveSpacing(context, 12)),
                  _buildViewToggle(context),
                  SizedBox(height: _responsiveSpacing(context, 12)),
                  _buildTourList(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                ],
              ),
            ),
          ),
          if (_selectedTourIndices.isNotEmpty) _buildSelectionInfoBar(context),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, double height) {
    return AppBar(
      elevation: 0,
      toolbarHeight: height,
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
        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Manage Tour Plans',
        style: TextStyle(
          color: Colors.white,
          fontSize: _responsiveFontSize(context, 18),
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: false,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: _responsiveSpacing(context, 16)),
          child: IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white, size: 22),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildUserSummaryCard(BuildContext context) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Avatar
          CircleAvatar(
            radius: _responsiveFontSize(context, 24),
            backgroundColor: AppColors.darkPurple.withOpacity(0.1),
            child: Icon(
              Icons.person,
              size: _responsiveFontSize(context, 24),
              color: AppColors.darkPurple,
            ),
          ),
          SizedBox(width: _responsiveSpacing(context, 12)),

          /// Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔥 Row 1: Name + Status
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        'Rajesh Kumar',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    SizedBox(width: _responsiveSpacing(context, 8)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: _responsiveSpacing(context, 12),
                        vertical: _responsiveSpacing(context, 6),
                      ),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 245, 173, 135),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        'Pending Approval',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 12),
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: _responsiveSpacing(context, 6)),

                /// 🔥 Row 2: Territory
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Territory: ',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                      TextSpan(
                        text: 'Koramangala Zone',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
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

  /* Widget _buildUserSummaryCard(BuildContext context) {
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
            radius: _responsiveFontSize(context, 24),
            backgroundColor: AppColors.darkPurple.withOpacity(0.1),
            child: Icon(
              Icons.person,
              size: _responsiveFontSize(context, 24),
              color: AppColors.darkPurple,
            ),
          ),
          SizedBox(width: _responsiveSpacing(context, 12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rajesh Kumar',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 14),
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: _responsiveSpacing(context, 4)),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Territory: ',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                      TextSpan(
                        text: 'Koramangala Zone',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: _responsiveSpacing(context, 12),
              vertical: _responsiveSpacing(context, 6),
            ),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 245, 173, 135),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Pending Approval',
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 12),
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }*/

  Widget _buildMonthNavigation(BuildContext context) {
    final monthYear =
        '${_getMonthName(_currentMonth.month)} ${_currentMonth.year}';
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black87),
          onPressed: () => _navigateMonth(false),
          iconSize: _responsiveFontSize(context, 24),
        ),
        Text(
          monthYear,
          style: TextStyle(
            fontSize: _responsiveFontSize(context, 16),
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right, color: Colors.black87),
          onPressed: () => _navigateMonth(true),
          iconSize: _responsiveFontSize(context, 24),
        ),
      ],
    );
  }

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }

  Widget _buildFilterChips(BuildContext context) {
    final filters = [
      {'label': 'All', 'count': 12},
      {'label': 'Pending', 'count': 12},
      {'label': 'Approved', 'count': 0},
      {'label': 'Rejected', 'count': 0},
    ];

    return SizedBox(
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
              margin: EdgeInsets.only(right: _responsiveSpacing(context, 8)),
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 16),
                vertical: _responsiveSpacing(context, 8),
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.darkPurple
                    : const Color(0xFFEEEEEE),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Center(
                child: Text(
                  '${filters[index]['label']} (${filters[index]['count']})',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 13),
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : const Color(0xFF666666),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildViewToggle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'Calendar',
          style: TextStyle(
            fontSize: _responsiveFontSize(context, 13),
            fontWeight: FontWeight.w400,
            color: _isListView ? AppColors.black : AppColors.lightPurple,
          ),
        ),
        SizedBox(width: _responsiveSpacing(context, 8)),
        Container(width: 1, height: 20, color: Colors.grey.shade300),
        Transform.scale(
          scale: 0.75, // Make switch smaller
          child: Switch(
            value: _isListView,
            onChanged: (value) {
              setState(() {
                _isListView = value;
              });
            },
            activeColor: AppColors.darkPurple,
            inactiveThumbColor: Colors.grey,
            inactiveTrackColor: Colors.grey.shade300,
          ),
        ),

        // Thin grey vertical divider after toggle
        //  Container(width: 1, height: 20, color: Colors.grey.shade300),
        SizedBox(width: _responsiveSpacing(context, 8)),
        Text(
          'List',
          style: TextStyle(
            fontSize: _responsiveFontSize(context, 13),
            fontWeight: FontWeight.w400,
            color: _isListView ? AppColors.black : AppColors.lightPurple,
          ),
        ),
      ],
    );
  }

  Widget _buildTourList(BuildContext context) {
    if (!_isListView) {
      // Calendar view would go here
      return const Center(child: Text('Calendar view coming soon'));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _tourPlans.length,
      itemBuilder: (context, index) {
        final tour = _tourPlans[index];
        final isSelected = _selectedTourIndices.contains(index);
        final date = tour['date'] as DateTime;
        final formattedDate =
            '${_getMonthAbbr(date.month)} ${date.day} (${tour['dayOfWeek']})';

        return Padding(
          padding: EdgeInsets.only(bottom: _responsiveSpacing(context, 12)),
          child: _buildTourCard(
            context,
            index: index,
            date: formattedDate,
            location: tour['location'] as String,
            contacts: tour['contacts'] as int,
            status: tour['status'] as String,
            color: tour['color'] as Color,
            isSelected: isSelected,
          ),
        );
      },
    );
  }

  String _getMonthAbbr(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  Widget _buildTourCard(
    BuildContext context, {
    required int index,
    required String date,
    required String location,
    required int contacts,
    required String status,
    required Color color,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => _toggleTourSelection(index),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 236, 226, 238)
              : Colors.white, // Light purple when selected
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: AppColors.darkPurple, width: 1)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 1.5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left vertical color bar
            Container(
              width: 10,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(_responsiveSpacing(context, 12)),
                child: Row(
                  children: [
                    // Checkbox
                    SizedBox(
                      width: 22,
                      height: 22,
                      child: Checkbox(
                        value: isSelected,
                        onChanged: (_) => _toggleTourSelection(index),
                        activeColor: const Color(0xFF5A2D8A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    SizedBox(width: _responsiveSpacing(context, 12)),
                    // Vertical purple divider after checkbox - thicker
                    Container(
                      width: 3,
                      height: 40,
                      color: const Color(0xFF5A2D8A),
                    ),
                    SizedBox(width: _responsiveSpacing(context, 12)),
                    // Date on the left
                    Text(
                      date,
                      style: TextStyle(
                        fontSize: _responsiveFontSize(context, 14),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: _responsiveSpacing(context, 12)),
                    // Vertical divider after date
                    Container(
                      width: 1,
                      height: 40,
                      color: Colors.grey.shade300,
                    ),
                    SizedBox(width: _responsiveSpacing(context, 12)),
                    // New column on right: Location and contact count
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //   Bangalore - first row
                          Text(
                            location,
                            style: TextStyle(
                              fontSize: _responsiveFontSize(context, 12),
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: _responsiveSpacing(context, 4)),
                          // Count of contacts - second row
                          Text(
                            '$contacts Contacts',
                            style: TextStyle(
                              fontSize: _responsiveFontSize(context, 12),
                              fontWeight: FontWeight.w400,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Right side: Status pill with arrow outside
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: _responsiveSpacing(context, 8),
                            vertical: _responsiveSpacing(context, 4),
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD54F),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              fontSize: _responsiveFontSize(context, 12),
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF5D4037),
                            ),
                          ),
                        ),
                        SizedBox(width: _responsiveSpacing(context, 4)),
                        // Arrow icon outside the pill
                        Icon(
                          Icons.arrow_forward_ios,
                          size: _responsiveFontSize(context, 12),
                          color: Colors.grey.shade600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionInfoBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: _responsiveSpacing(context, 16),
        vertical: _responsiveSpacing(context, 12),
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFF7F7F7),
        border: Border(top: BorderSide(color: Color(0xFFE0E0E0), width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${_selectedTourIndices.length} tour${_selectedTourIndices.length == 1 ? '' : 's'} selected',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 13),
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
          Text(
            ' | ',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 13),
              color: Colors.grey,
            ),
          ),
          GestureDetector(
            onTap: _selectAllTours,
            child: Text(
              'Select All',
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 13),
                fontWeight: FontWeight.w500,
                color: const Color(0xFF5A2D8A),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: _responsiveSpacing(context, 16),
        right: _responsiveSpacing(context, 16),
        top: _responsiveSpacing(context, 8),
        bottom:
            MediaQuery.of(context).padding.bottom +
            _responsiveSpacing(context, 8),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _selectedTourIndices.isNotEmpty
                  ? () {
                      // Handle reject
                    }
                  : null,
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  vertical: _responsiveSpacing(context, 14),
                ),
                side: BorderSide(
                  color: _selectedTourIndices.isNotEmpty
                      ? const Color(0xFFE53935)
                      : Colors.grey.shade300,
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                'Reject',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: _selectedTourIndices.isNotEmpty
                      ? const Color(0xFFE53935)
                      : const Color.fromARGB(255, 179, 169, 169),
                ),
              ),
            ),
          ),
          SizedBox(width: _responsiveSpacing(context, 12)),
          Expanded(
            child: ElevatedButton(
              onPressed: _selectedTourIndices.isNotEmpty
                  ? () {
                      /* Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyTeamTourPlansScreen(),
                        ),
                      );*/
                      // Handle approve
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedTourIndices.isNotEmpty
                    ? const Color(0xFF43A047)
                    : Colors.grey.shade300,
                padding: EdgeInsets.symmetric(
                  vertical: _responsiveSpacing(context, 14),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: Text(
                'Approve',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: _selectedTourIndices.isNotEmpty
                      ? Colors.white
                      : Colors.grey.shade400,
                ),
              ),
            ),
          ),
          SizedBox(width: _responsiveSpacing(context, 12)),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                /* Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyTeamTourPlansScreen(),
                  ),
                );*/
                // Handle approve all
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.darkPurple,
                padding: EdgeInsets.symmetric(
                  vertical: _responsiveSpacing(context, 14),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: Text(
                'Approve All',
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
  }
}
