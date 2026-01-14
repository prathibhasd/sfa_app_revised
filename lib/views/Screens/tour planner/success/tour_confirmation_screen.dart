import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '/components/color.dart';

class TourConfirmationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,

        title: const Text(
          'Tour Confirmation',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.close, color: Colors.white, size: 24),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth:
                    900, // 👈 controls card width (adjust 850–950 if needed)
              ),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    // Background Sparkle Effect
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.15,
                        child: SvgPicture.asset(
                          'assets/sparkles.svg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _successSection(),
                          const Divider(height: 32),
                          _contentSplit(),
                          const SizedBox(height: 24),
                          _bottomButtons(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _successSection() {
    return Column(
      children: [
        Icon(Icons.check_circle, color: Colors.green, size: 80),
        const SizedBox(height: 10),
        Text(
          'Tour Planned Successfully!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.darkPurple,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Your tour has been scheduled for Dec 15, 2024 in  Bangalore ',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _contentSplit() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 5, child: _tourSummary()),

        const SizedBox(width: 4), // 👈 small gap (left side)
        Container(width: 1, height: 300, color: Colors.grey.shade300),
        const SizedBox(width: 28), // 👈 larger gap (right side)

        Expanded(flex: 4, child: _quickActions()),
      ],
    );
  }

  Widget _quickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.darkPurple,
          ),
        ),
        SizedBox(height: 8),
        _actionButton(Icons.visibility, 'View Tour Details'),
        _actionButton(Icons.calendar_today, 'Add to Calendar'),
        _actionButton(Icons.share, 'Share Tour Plan'),
        _actionButton(Icons.notifications, 'Set Reminders'),
      ],
    );
  }

  Widget _actionButton(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: SizedBox(
        width: 300,
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(icon, color: Colors.white),
          label: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkPurple,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tourSummary() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tour Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.darkPurple,
            ),
          ),
          SizedBox(height: 8),
          _summaryRow(Icons.location_on, 'HQ - Bangalore'),
          _summaryRow(Icons.calendar_today, 'Date – Dec 15, 2024'),
          _summaryRow(Icons.map, 'Territory – South East Zone'),
          SizedBox(height: 8),
          _doctorList(),
        ],
      ),
    );
  }

  Widget _summaryRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.darkPurple),
        SizedBox(width: 8),
        Text(text, style: TextStyle(color: Colors.black)),
      ],
    );
  }

  Widget _doctorList() {
    return Column(
      children: List.generate(3, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            children: [
              CircleAvatar(
                child: Icon(Icons.person, color: AppColors.darkPurple),
              ),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dr. Name $index',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Specialty',
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _bottomButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _flatButton('Back to Calendar'),
        const SizedBox(width: 16),
        _flatButton('Plan Another Tour'),
      ],
    );
  }

  Widget _flatButton(String text) {
    return SizedBox(
      height: 44,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.darkPurple,
          foregroundColor: Colors.white, // ✅ correct way
          side: BorderSide(color: AppColors.darkPurple),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // pill shape like image
          ),
          padding: const EdgeInsets.symmetric(horizontal: 28),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
