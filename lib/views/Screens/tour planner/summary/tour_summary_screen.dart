import 'package:flutter/material.dart';
import '/components/color.dart';

class TourSummaryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,
        toolbarHeight: 72,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: false,
        titleSpacing: 0,
        title: const Text(
          'Tour Summary',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Step 3 of 3',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _tourDetailsCard(),
              SizedBox(height: 16),
              _selectedContactsCard(),
              SizedBox(height: 16),
              _notesSection(),
              SizedBox(height: 16),
              _objectivesSection(),
              SizedBox(height: 16),
              _summaryStats(),
              SizedBox(height: 16),
              _actionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tourDetailsCard() {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.location_city, color: Color(0xFF2D164F)),
                SizedBox(width: 8),
                Text(
                  'Tour Details',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              'HQ - Bangalore',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Row(
              children: <Widget>[
                Icon(Icons.calendar_today, color: Color(0xFF2D164F)),
                SizedBox(width: 8),
                Text('Date: Dec 15'),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: <Widget>[
                Icon(Icons.location_on, color: Color(0xFF2D164F)),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Territory: South East Zone, Bangalore Urban'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _selectedContactsCard() {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  'Selected Contacts',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.expand_more, color: Color(0xFF2D164F)),
              ],
            ),
            SizedBox(height: 12),
            Text('5 Doctors selected'),
            SizedBox(height: 12),
            _contactList(),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'View All (5)',
                  style: TextStyle(color: Color(0xFF2D164F)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactList() {
    return Column(
      children: List.generate(3, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              CircleAvatar(
                radius: 18, // 👈 smaller avatar
                backgroundColor: Color(0xFFEDE7F6),
                child: Icon(Icons.person, size: 18, color: Color(0xFF2D164F)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'Dr. Name $index',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Specialization',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _notesSection() {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Additional Notes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Enter tour notes (optional)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _objectivesSection() {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tour Objectives',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            GridView.count(
              crossAxisCount: 2, // ✅ 2 per row
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 4, // ✅ compact height
              children: [
                _objectiveItem('Product promotion'),
                _objectiveItem('Sample distribution'),
                _objectiveItem('Feedback collection'),
                _objectiveItem('Market research'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _objectiveItem(String title) {
    return Row(
      children: [
        Checkbox(
          value: true,
          onChanged: (val) {},
          activeColor: Color(0xFF2D164F),
        ),
        Expanded(child: Text(title, style: const TextStyle(fontSize: 14))),
      ],
    );
  }

  Widget _summaryStats() {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Heading on top
            const Text(
              'Summary Stats',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // ✅ Stats in a row below
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _summaryStat(
                  icon: Icons.access_time,
                  title: 'Estimated Time',
                  value: '1 Day',
                ),
                _summaryStat(
                  icon: Icons.map,
                  title: 'Distance',
                  value: '~25 km',
                ),
                _summaryStat(
                  icon: Icons.people,
                  title: 'Total Contacts',
                  value: '5',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryStat({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: Color(0xFF2D164F), size: 22),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _actionButtons() {
    return Row(
      children: <Widget>[
        Expanded(
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Color(0xFF2D164F)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
            child: Text(
              'Edit Tour',
              style: TextStyle(color: Color(0xFF2D164F)),
            ),
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF2D164F),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
            child: Text(
              'Confirm & Save Tour',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
