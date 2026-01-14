import 'package:flutter/material.dart';
import '/components/color.dart';

class TourPlannerTimelineMob extends StatelessWidget {
  TourPlannerTimelineMob({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        primary: true,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 70,
        centerTitle: true,
        title: const Text(
          'Tour Planner',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: AppColors.primary),
            ),
          ),
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.darkPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        /// 👇 TABS INSIDE APPBAR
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
                  _tabItem('Calendar', false),
                  _tabItem('Timeline', true),
                  _tabItem('Map', false),
                ],
              ),
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          Divider(height: 1, color: Colors.grey),
          // Month Selector
          Container(
            // padding: EdgeInsets.symmetric(vertical: 8),
            padding: EdgeInsets.zero,
            //color: Color(0xFFF0F0F0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.chevron_left, color: Colors.black54),
                  onPressed: () {},
                ),
                Text(
                  'December 2024',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: Icon(Icons.chevron_right, color: Colors.black54),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          //Divider(height: 1, color: Colors.grey),
          // Filter Pills
          Container(
            margin: EdgeInsets.zero, // 👈 important
            padding: const EdgeInsets.symmetric(vertical: 2),
            //color: const Color(0xFFF0F0F0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _filterPill('All', true),
                _filterPill('HQ', false),
                _filterPill('Ex HQ', false),
                _filterPill('OS', false),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(8.0),
              itemCount: _tours.length,
              itemBuilder: (context, index) {
                final tour = _tours[index];
                return _buildTourCard(tour);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Transform.translate(
        offset: const Offset(0, 17), // 👈 increase for more downward movement
        child: FloatingActionButton.extended(
          onPressed: () {},
          label: const Text('Plan New Tour'),
          icon: const Icon(Icons.add),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _tabItem(String text, bool selected) {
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
  }

  Widget _filterPill(String text, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Container(
        constraints: const BoxConstraints(
          minWidth: 72, // 👈 makes pills wider like image
        ),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 64, 9, 98) // purple active
              : const Color(0xFFE5E5E5), // soft grey inactive
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildTourCard(Map<String, dynamic> tour) {
    final bool isSelected = tour['selected'];

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: isSelected ? 4 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isSelected
            ? const BorderSide(color: AppColors.primary, width: 2)
            : BorderSide.none,
      ),
      color: isSelected ? const Color(0xFFF3E5F5) : Colors.white,
      child: Row(
        children: [
          // 🔹 Thin purple strip (left design)
          Container(
            width: 5,
            height: 90,
            decoration: BoxDecoration(
              color: const Color(0xFF6A1B9A),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
          ),

          // 🔹 Date column
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  tour['day'], // Dec
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                Text(
                  tour['date'], // 4
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6A1B9A), // 👈 ONLY date purple
                  ),
                ),
                Text(
                  tour['weekday'], // Thu
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),

          // 🔹 Thin vertical divider
          Container(height: 60, width: 1, color: Colors.grey.shade300),

          // 🔹 Main content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 16,
                        color: Color(0xFF6A1B9A),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        tour['location'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.group, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        tour['contacts'],
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 🔹 Arrow
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.chevron_right, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  final List<Map<String, dynamic>> _tours = [
    {
      'day': 'Dec',
      'date': '4',
      'weekday': 'Thu',
      'location': 'HQ Bangalore',
      'contacts': '8 Contacts',
      'selected': false,
    },
    {
      'day': 'Dec',
      'date': '5',
      'weekday': 'Fri',
      'location': 'HQ Bangalore',
      'contacts': '6 Contacts',
      'selected': false,
    },
    {
      'day': 'Dec',
      'date': '8',
      'weekday': 'Mon',
      'location': 'HQ Bangalore',
      'contacts': '7 Contacts',
      'selected': false,
    },
    {
      'day': 'Dec',
      'date': '9',
      'weekday': 'Tue',
      'location': 'HQ Bangalore',
      'contacts': '5 Contacts',
      'selected': false,
    },
    {
      'day': 'Dec',
      'date': '10',
      'weekday': 'Wed',
      'location': 'Ex HQ Tumkur',
      'contacts': '4 Contacts',
      'selected': true,
    },
    {
      'day': 'Dec',
      'date': '12',
      'weekday': 'Fri',
      'location': 'HQ Bangalore',
      'contacts': '8 Contacts',
      'selected': false,
    },
    {
      'day': 'Dec',
      'date': '15',
      'weekday': 'Mon',
      'location': 'HQ Bangalore',
      'contacts': '6 Contacts',
      'selected': false,
    },
  ];
}
