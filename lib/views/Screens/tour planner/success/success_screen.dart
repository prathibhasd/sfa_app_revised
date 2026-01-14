import 'package:flutter/material.dart';
import 'package:sfa_app_revised/views/Screens/tour%20planner/timeline/tourplannertimeline.dart';

class SuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: 40),
                Icon(
                  Icons.check_circle_outline_rounded,
                  size: 120,
                  color: Colors.green,
                ),
                SizedBox(height: 16),
                Text(
                  'Tour Planned Successfully!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D164F),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Text(
                  'Your tour has been scheduled',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                _infoCard(),
                SizedBox(height: 24),
                _actionButtons(),
                SizedBox(height: 24),
                _bottomButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 16, // ⬆️ increased height
          horizontal: 12,
        ),
        child: Row(
          children: <Widget>[
            Expanded(child: _infoColumn(Icons.location_city, 'HQ - Bangalore')),
            _divider(),
            Expanded(child: _infoColumn(Icons.calendar_today, 'Dec 15, 2024')),
            _divider(),
            Expanded(child: _infoColumn(Icons.people, '5 Doctors')),
          ],
        ),
      ),
    );
  }

  Widget _infoColumn(IconData icon, String text) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          icon,
          size: 28, // ⬆️ bigger icon
          color: const Color(0xFF2D164F),
        ),
        const SizedBox(height: 8), // ⬆️ more spacing
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14, // ⬆️ bigger text
            fontWeight: FontWeight.w400,
            color: Color(0xFF2D164F),
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    return Container(height: 100, width: 1, color: Colors.grey);
  }

  Widget _actionButtons() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _outlinedButton(Icons.visibility, 'View Tour Details'),
        SizedBox(height: 12),
        _outlinedButton(Icons.calendar_today, 'Add to Calendar'),
        SizedBox(height: 12),
        _outlinedButton(Icons.share, 'Share Tour Plan'),
      ],
    );
  }

  Widget _bottomButtons() {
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
              'Back to Calendar',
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
              'Plan Another Tour',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _outlinedButton(IconData icon, String text) {
    return SizedBox(
      width: double.infinity, // 👈 full width
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: Icon(icon),
        label: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.darkPurple,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: const BorderSide(color: AppColors.darkPurple),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
    );
  }

  /* Widget _outlinedButton(IconData icon, String text) {
    return OutlinedButton.icon(
      
      onPressed: () {},
      icon: Icon(icon, color: Color(0xFF2D164F)),
      label: Text(text, style: TextStyle(color: Color(0xFF2D164F))),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Color(0xFF2D164F)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
        ),
      ),
    );
  }*/
}
