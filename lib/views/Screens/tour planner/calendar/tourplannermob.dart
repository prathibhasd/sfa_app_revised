import 'package:flutter/material.dart';
import '/components/color.dart';
import 'tourplannertab.dart';
import '../timeline/tourplannertimelinemob.dart';
import '../location/locationmob.dart';
import '../os_cities/select_os_cities_screen.dart';
import '../ex_hq/ex_hq_mob.dart';
import '../success/success_screen.dart';
import '../workingday/working_day_location_screen.dart';
import '../daytype/select_day_type_screen.dart';

class TourPlannerScreen extends StatefulWidget {
  @override
  _TourPlannerScreenState createState() => _TourPlannerScreenState();
}

class _TourPlannerScreenState extends State<TourPlannerScreen> {
  String _selectedDate = 'December 2024';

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

  //TourPlannerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple, // 🔥 Purple
        elevation: 0,
        toolbarHeight: 56,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          'Tour Planner',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/images/human.jpg'),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15), // lighter shade
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  _tabItem(
                    text: 'Calendar',
                    selected: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => TourPlannerScreen()),
                      );
                    },
                  ),
                  _tabItem(
                    text: 'Timeline',
                    selected: false,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TourPlannerTimelineMob(),
                        ),
                      );
                    },
                  ),
                  _tabItem(
                    text: 'Map',
                    selected: false,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SuccessScreen()),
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
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Month Selector
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left),
                          onPressed: () {},
                        ),
                        DropdownButton<String>(
                          value: _selectedDate,
                          icon: const Icon(
                            Icons.calendar_today,
                            color: Colors.grey,
                          ),
                          iconSize: 24,
                          elevation: 16,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedDate = newValue!;
                            });
                          },
                          items: _months
                              .map<DropdownMenuItem<String>>(
                                (String value) => DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                ),
                              )
                              .toList(),
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right),
                          onPressed: () {},
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Stats
                    // Replace your current Padding widget with this:
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _statItem('Planned Tours:', '12'),

                          _statItem('HQ (Bangalore):', '8'),

                          _statItem(
                            'Ex HQ:',
                            '3',
                            onTap: () {
                              /*  Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      SelectExHqCitiesScreen(), // 👈 your page
                                ),
                              );*/
                            },
                          ),

                          _statItem(
                            'OS:',
                            '1',
                            onTap: () {
                              /*  Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      SelectOSCitiesScreen(), // 👈 your page
                                ),
                              );*/
                            },
                          ),
                        ],
                      ),
                    ),

                    /*  Padding(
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
                    ),*/
                    const SizedBox(height: 16),

                    // Calendar
                    _buildCalendar(),

                    const SizedBox(height: 16),

                    // Legend
                    Row(
                      children: [
                        Expanded(
                          child: _buildLegend(
                            const Color.fromARGB(255, 48, 11, 55),
                            'HQ - Bangalore',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildLegend(
                            const Color(0xFF2196F3),
                            'Ex HQ - Tumkur, Sira',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildLegend(
                            const Color(0xFFFF9800),
                            'OS - Mysore, Madikeri',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 80), // 👈 space for bottom button
                  ],
                ),
              ),
            ),

            // 🔹 Fixed bottom button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        // builder: (_) => LocationSelectionScreen(),
                        builder: (_) => SelectDayTypeScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Plan New Tour',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabItem({
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          height: 36, // keeps tap area good
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? Colors.white.withOpacity(0.25)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  /*Widget _tabItem(String text, bool selected) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? Colors.white.withOpacity(0.25) // highlighted tab
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }*/
  Widget _statItem(String title, String value, {VoidCallback? onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap, // ✅ click handling
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  /*  Widget _statItem(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 2, // 👈 prevents cut
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
            /*  style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Color.fromARGB(137, 14, 14, 14),
            ),*/
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }*/

  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // 👈 IMPORTANT (no extra height)
        children: [
          // 🔹 Week day header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _WeekDay('S', isGrey: true),
              _WeekDay('M'),
              _WeekDay('T'),
              _WeekDay('W'),
              _WeekDay('T'),
              _WeekDay('F'),
              _WeekDay('S'),
            ],
          ),

          const SizedBox(height: 6),

          // 🔹 Calendar Grid
          GridView.builder(
            shrinkWrap: true, // 👈 closes height after last row
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 35, // 5 weeks
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 0,
              crossAxisSpacing: 0,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              final day = index - 2; // adjust start day

              final isSelected = day == 10;
              final hasHQ = day == 8 || day == 11 || day == 15;
              final hasExHQ = day == 16;
              final hasOS = day == 20 || day == 13 || day == 17;

              return Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300, width: 0.5),
                  color: isSelected
                      ? const Color(0xFFEDE7F6)
                      : Colors.transparent,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (day > 0 && day <= 31)
                      Text(
                        '$day',
                        style: TextStyle(
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),

                    const SizedBox(height: 4),

                    // 🔹 Status dots
                    Column(
                      children: [
                        if (hasHQ) _statusItem('HQ', Colors.purple),
                        if (hasExHQ) _statusItem('HQ', Colors.blue),
                        if (hasOS) _statusItem('OS', Colors.orange),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _statusItem(String text, Color color) {
    return Container(
      margin: const EdgeInsets.only(top: 3),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15), // shaded background
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // 👈 wraps content
        children: [
          // 🔹 Dot
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),

          const SizedBox(width: 4),

          // 🔹 Text
          Text(
            text,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: color,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  /* Widget _statusItem(String text, Color color) {
    return Container(
      margin: const EdgeInsets.only(top: 3),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15), // 👈 shaded background
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: color,
          height: 1,
        ),
      ),
    );
  }*/

  /*  Widget _statusItem(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(fontSize: 9, height: 1)),
        ],
      ),
    );
  }*/

  Widget _buildLegend(Color color, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _WeekDay extends StatelessWidget {
  final String text;
  final bool isGrey;

  const _WeekDay(this.text, {this.isGrey = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: isGrey ? Colors.grey : Colors.black87,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

Widget _dot(Color color) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 2),
    width: 6,
    height: 6,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
