import 'package:flutter/material.dart';
//import '/components/color.dart';

import '../timeline/tourplannertimeline.dart';
import 'package:sfa_app_revised/components/color.dart' as app;
//import 'package:sfa_app_revised/views/otp_screens/tour planner/tourplannertimeline.dart';
import '../location/select_location_tablet.dart';
import '../daytype/select_day_type_tablet.dart';

class TourPlannerTab extends StatefulWidget {
  @override
  _TourPlannerTabState createState() => _TourPlannerTabState();
}

class _TourPlannerTabState extends State<TourPlannerTab> {
  final List<String> _months = [
    'January 2024',
    'February 2024',
    'March 2024',
    'April 2024',
    'May 2024',
    'June 2024',
    'July 2024',
    'August 2024',
    'September 2024',
    'October 2024',
    'November 2024',
    'December 2024',
  ];

  String _selectedMonth = 'December 2024';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false, // 👈 IMPORTANT
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [app.AppColors.darkPurple, app.AppColors.darkPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Tour Planner',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/images/human.jpg'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔹 Header Tabs (Calendar | Timeline | Map + Month)
          _buildHeaderTabs(),

          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _statItem('Planned Tours:', '12'),
                _statItem('HQ (Bangalore):', '8'),
                _statItem('Ex HQ:', '3'),
                _statItem('OS:', '1'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey[300]),
          const SizedBox(height: 8),
          // 🔹 EXISTING layout (UNCHANGED)
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isLandscape = constraints.maxWidth > 600;

                if (isLandscape) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 📅 Calendar
                      Expanded(flex: 3, child: _buildCalendar()),

                      VerticalDivider(width: 1, color: Colors.grey[300]),

                      // 📊 Right info panel (SCROLLABLE)
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              // 🔹 Scrollable cards
                              Expanded(
                                child: SingleChildScrollView(
                                  child: _buildInfoCards(),
                                ),
                              ),

                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  // 📱 Portrait
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildCalendar(),
                      Divider(height: 1, color: Colors.grey[300]),
                      _buildInfoCards(),

                      const SizedBox(height: 8),
                    ],
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _statItem(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
      ), // 👈 space BETWEEN pills
      padding: const EdgeInsets.symmetric(
        vertical: 14, // ↑ more height
        horizontal: 12, // ↑ more width
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12), // smoother pill
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
            /* style: const TextStyle(
              fontSize: 12, // ↑
              fontWeight: FontWeight.w700,
              color: Color.fromARGB(150, 14, 14, 14),
            ),*/
          ),
          const SizedBox(height: 8), // ↑ spacing
          Text(
            value,
            style: const TextStyle(
              fontSize: 16, // ↑
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              //color: Colors.grey[100],
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _tabItem(
                  text: 'Calendar',
                  isSelected: true,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => TourPlannerTab()),
                    );
                  },
                ),
                _tabItem(
                  text: 'Timeline',
                  isSelected: false,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => TourPlannerTimeline()),
                    );
                  },
                ),
                _tabItem(
                  text: 'Map',
                  isSelected: false,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => TourPlannerTimeline()),
                    );
                  },
                ),
              ],

              /* children: [
                _tabItem('Calendar', true),
                _tabItem('Timeline', false),
                _tabItem('Map', false),
              ],*/
            ),
          ),
          const SizedBox(width: 24),
          Row(
            children: const [
              Icon(Icons.chevron_left, size: 20),
              SizedBox(width: 4),
              Text(
                'December 2024',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(width: 4),
              Icon(Icons.chevron_right, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tabItem({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? app.AppColors.primary.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? app.AppColors.primary : Colors.black87,
          ),
        ),
      ),
    );
  }

  /*Widget _tabItem(String text, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? app.AppColors.primary.withOpacity(0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: isSelected ? app.AppColors.primary : Colors.black87,
        ),
      ),
    );
  }*/

  Widget _buildCalendar() {
    final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    // Dummy tour data (replace later with API)
    final Map<int, Map<String, dynamic>> tourData = {
      3: {'label': 'Bangalore/HQ', 'color': const Color(0xFF9C27B0)},
      4: {'label': 'Bangalore/HQ', 'color': const Color(0xFF9C27B0)},
      5: {'label': 'Bangalore/HQ', 'color': const Color(0xFF9C27B0)},
      9: {'label': 'Tumkur/Sira', 'color': const Color(0xFF2196F3)},
      10: {'label': 'Tumkur/Sira', 'color': const Color(0xFF2196F3)},
      23: {'label': 'Mysore/Madikeri', 'color': const Color(0xFFFF9800)},
      24: {'label': 'Mysore/Madikeri', 'color': const Color(0xFFFF9800)},
      29: {'label': 'Mysore/Madikeri', 'color': const Color(0xFFFF9800)},
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          /// hhh Header
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {},
              ),
              Text(
                _selectedMonth, // e.g. December 2024
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// Days Header (Sun–Sat)
          Row(
            children: days
                .map(
                  (day) => Expanded(
                    child: Center(
                      child: Text(
                        day,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: 8),

          /// Calendar Grid
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 1.1,
              ),
              itemCount: 35, // includes empty cells
              itemBuilder: (context, index) {
                final date = index - 2; // shift start day (adjust if needed)

                if (date < 1 || date > 31) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                  );
                }

                final tour = tourData[date];

                return Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Date number
                      Text(
                        '$date',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 4),

                      /// Tour Pill
                      if (tour != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: tour['color'],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            tour['label'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _legendPill({required Color color, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: color, // solid background
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        //mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 4,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white, // 👈 white text
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCards() {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // 👈 LEFT ALIGN
                children: const [
                  Text(
                    'Monthly Overview',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _OverviewItem(label: 'Planned', value: '12'),
                      ),
                      Expanded(
                        child: _OverviewItem(label: 'HQ Bangalore', value: '8'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Expanded(
                        child: _OverviewItem(label: 'Ex HQ', value: '3'),
                      ),
                      Expanded(
                        child: _OverviewItem(label: 'OS', value: '1'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 16.0),
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Upcoming Tours',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _upcomingTourRow('Dec 12', 'Bangalore', '8 Contacts'),

                  _upcomingTourRow('Dec 12', 'Bangalore', '8 Contacts'),
                  const SizedBox(height: 8),

                  _upcomingTourRow('Dec 15', 'Tumkur', '6 Contacts'),
                  const SizedBox(height: 8),

                  _upcomingTourRow('Dec 20', 'Mysore', '5 Contacts'),
                ],
              ),
            ),
          ),

          SizedBox(height: 16.0),
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    'Legend',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  _legendPill(
                    color: app.AppColors.primary, // Purple
                    text: 'HQ: Bangalore',
                  ),
                  const SizedBox(height: 8),

                  _legendPill(
                    color: const Color.fromARGB(255, 64, 140, 202), // Blue
                    text: 'Ex HQ: Tumkur, Sira',
                  ),
                  const SizedBox(height: 8),

                  _legendPill(
                    color: const Color.fromARGB(255, 220, 92, 38), // Orange
                    text: 'OS: Mysore, Madikeri',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12), // 👈 minimal gap
          // -------- Plan New Tour Button --------
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SelectDayTypeTablet(),
                  ),
                );
              },
              icon: const Icon(Icons.add, size: 18, color: Colors.white),
              label: const Text(
                'Plan New Tour',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: app.AppColors.primary,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _upcomingTourRow(String date, String location, String contacts) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          date,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 6),
        const Text('–', style: TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(width: 6),

        Expanded(
          child: Text(
            location,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ),

        const SizedBox(width: 6),
        const Text('–', style: TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(width: 6),

        Flexible(
          child: Text(
            contacts,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  /* Widget _upcomingTourRow(String date, String location, String contacts) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          date,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 6),
        const Text('–', style: TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(width: 6),

        Text(
          location,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 6),
        const Text('–', style: TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(width: 6),

        Text(
          contacts,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }*/

  /* Widget _upcomingTourRow(String date, String location, String contacts) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          date,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 8),
        const Text('–', style: TextStyle(fontSize: 12)),
        const SizedBox(width: 8),

        Expanded(
          child: Text(
            location,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),

        const SizedBox(width: 8),
        const Text('–', style: TextStyle(fontSize: 12)),
        const SizedBox(width: 8),

        Text(
          contacts,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }*/

  /*Widget _upcomingTourRow(String date, String location, String contacts) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          date,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),

        Text(
          location,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),

        Text(
          contacts,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }*/

  /* Widget _upcomingTourRow(String date, String location, String contacts) {
    return Row(
      children: [
        Text(
          date,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
          //style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            location,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ),
        Text(
          contacts,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
          //style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }*/
}

class _OverviewItem extends StatelessWidget {
  final String label;
  final String value;

  const _OverviewItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
          // style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
