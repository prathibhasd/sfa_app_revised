import 'package:flutter/material.dart';
import '/components/color.dart';
import '/utils/responsive_text.dart';
import '../success/tour_confirmation_screen.dart';

class TourSummaryTabletScreen extends StatelessWidget {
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
            fontSize: 26,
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
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),

      backgroundColor: const Color.fromARGB(255, 238, 238, 251),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // LEFT SIDE
              // LEFT SIDE
              // LEFT SIDE
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter, // ⭐ Stick to top
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [_leftSide(context)],
                    ),
                  ),
                ),
              ),
              //  Expanded(child: _leftSide(context)),
              SizedBox(width: 16),
              // RIGHT SIDE
              // RIGHT SIDE
              Expanded(
                child: Align(
                  alignment: Alignment
                      .topCenter, // ⭐ Align the scrollable content to top
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _selectedContactsCard(context),
                        const SizedBox(height: 12),
                        _summaryStatsCard(context),
                        const SizedBox(height: 12),
                        _actionButtons(context),
                      ],
                    ),
                  ),
                ),
              ),
              /*  Expanded(
                child: SingleChildScrollView(
                  child: Align(
                    alignment: Alignment.topRight, // ⭐ key line
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min, // ⭐ prevents centering
                      children: [
                        _selectedContactsCard(context),
                        const SizedBox(height: 12),
                        _summaryStatsCard(context),
                        const SizedBox(height: 12),
                        _actionButtons(),
                      ],
                    ),
                  ),
                ),
              ),*/
            ],
          ),
        ),
      ),
    );
  }

  Widget _leftSide(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // ⭐ Wrap to content height
          children: [
            Text('Tour Details', style: ResponsiveText.heading(context)),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'HQ: \n Bangalore',
                    style: ResponsiveText.body(context),
                  ),
                ),
                Expanded(
                  child: Text(
                    'Date:\n Dec 15, 2024',
                    style: ResponsiveText.body(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Territory: \n South Bangalore, Koramangala, Jayanagar',
              style: ResponsiveText.body(context),
            ),
            SizedBox(height: 12),
            _mapPreview(),
            SizedBox(height: 12),
            Text('Additional Notes', style: ResponsiveText.heading(context)),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Focus on new product launch materials. Confirm feedback collection from key specialists.',
                style: ResponsiveText.body(context),
              ),
            ),
            SizedBox(height: 12),
            Text('Tour Objectives', style: ResponsiveText.heading(context)),
            SizedBox(height: 8),
            _checkboxList(),
          ],
        ),
      ),
    );
  }
  /* Widget _leftSide(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tour Details', style: ResponsiveText.heading(context)),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'HQ: \n Bangalore',
                    style: ResponsiveText.body(context),
                  ),
                ),
                Expanded(
                  child: Text(
                    'Date:\n Dec 15, 2024',
                    style: ResponsiveText.body(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Territory: \n South Bangalore, Koramangala, Jayanagar',
              style: ResponsiveText.body(context),
            ),
            SizedBox(height: 12),
            _mapPreview(),
            SizedBox(height: 12),
            Text('Additional Notes', style: ResponsiveText.heading(context)),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Focus on new product launch materials. Confirm feedback collection from key specialists.',
                style: ResponsiveText.body(context),
              ),
            ),
            SizedBox(height: 12),
            Text('Tour Objectives', style: ResponsiveText.heading(context)),
            SizedBox(height: 8),
            _checkboxList(),
          ],
        ),
      ),
    );
  }*/

  Widget _mapPreview() {
    return Stack(
      children: [
        Container(
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade300, // border color
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/pharmit_logo.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
        Positioned(
          bottom: 8,
          right: 8,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.darkPurple,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text('Route Preview', style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }

  Widget _checkboxList() {
    return Column(
      children: [
        CheckboxListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          visualDensity: VisualDensity(vertical: -2),
          value: true,
          onChanged: (val) {},
          title: Text('Product promotion'),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          visualDensity: VisualDensity(vertical: -2),
          value: true,
          onChanged: (val) {},
          title: Text('Sample distribution'),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          visualDensity: VisualDensity(vertical: -2),
          value: true,
          onChanged: (val) {},
          title: Text('Feedback collection'),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          visualDensity: VisualDensity(vertical: -2),
          value: true,
          onChanged: (val) {},
          title: Text('Market research'),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ],
    );
  }

  Widget _selectedContactsCard(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      'Selected Contacts (5)',
                      style: (TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      )),
                    ),
                  ),
                  TextButton(onPressed: () {}, child: Text('Edit Selection')),
                ],
              ),
              SizedBox(height: 8),
              _contactList(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactList(BuildContext context) {
    return Column(
      children: List.generate(5, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            crossAxisAlignment:
                CrossAxisAlignment.start, // ⭐ important for 3 lines
            children: [
              const CircleAvatar(child: Icon(Icons.person)),
              const SizedBox(width: 8),

              /// LEFT TEXT BLOCK
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dr. Name $index',
                    style: (TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    )),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Specialty',
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Clinic / Hospital Name', // ✅ new line
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ],
              ),

              const Spacer(),

              /// RIGHT SIDE LAST VISIT
              Text(
                'Last Visit:\nNov 10',
                textAlign: TextAlign.right,
                style: TextStyle(color: Colors.black87, fontSize: 12),
              ),
            ],
          ),
        );
      }),
    );
  }

  /*Widget _contactList(BuildContext context) {
    return Column(
      children: List.generate(5, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            children: [
              CircleAvatar(child: Icon(Icons.person)),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Dr. Name $index', style: ResponsiveText.body(context)),
                  Text('Specialty', style: TextStyle(color: Colors.grey)),
                ],
              ),
              Spacer(),
              Text('Last Visit: Nov 10'),
            ],
          ),
        );
      }),
    );
  }*/

  Widget _summaryStatsCard(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // First row: Title
            Text('Summary Stats', style: ResponsiveText.heading(context)),
            const SizedBox(
              height: 12,
            ), // Standard space between title and stats
            // Second row: Stat blocks
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statBlock('Estimated Time', '1 Day', context),
                _statBlock('Distance', '~25 km', context),
                _statBlock('Total Contacts', '5', context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statBlock(String title, String value, BuildContext context) {
    return Column(
      children: [
        Text(title, style: ResponsiveText.body(context)),
        const SizedBox(height: 4), // Space between title and value
        Text(value, style: ResponsiveText.heading(context)),
      ],
    );
  }

  Widget _actionButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        OutlinedButton(onPressed: () {}, child: Text('Edit Tour')),
        SizedBox(width: 16),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => TourConfirmationScreen()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkPurple,
          ),
          child: Text(
            'Confirm & Save Tour',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
