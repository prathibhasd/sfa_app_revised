import 'package:flutter/material.dart';
import '/components/color.dart';
import '../workingday/working_day_location_screen.dart';
import '../nonworking/non_working_day_screen.dart';
import '../leave/leave_type_screen.dart';

class SelectDayTypeScreen extends StatefulWidget {
  const SelectDayTypeScreen({super.key});

  @override
  State<SelectDayTypeScreen> createState() => _SelectDayTypeScreenState();
}

class _SelectDayTypeScreenState extends State<SelectDayTypeScreen> {
  int selectedIndex = 0; // 0 = Working Day, 1 = Non-Working Day, 2 = Leave

  final Color primaryColor = const Color(0xFF3A1D5C);
  final Color bgColor = const Color(0xFFF4F4F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.darkPurple,

        // ✅ increase AppBar height
        toolbarHeight: 80,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        // ✅ left-aligned title
        centerTitle: false,
        titleSpacing: 0,
        title: const Text(
          'Select Day Type',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),

        // ✅ right aligned "Step 1 of 3" in white
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Step 1 of 3',
                style: TextStyle(
                  color: Colors.white, // pure white
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle('Selected Date(s)'),
                    const SizedBox(height: 8),

                    /// Date Chip
                    Wrap(
                      spacing: 8,
                      children: [
                        Chip(
                          label: const Text('Dec 15'),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          onDeleted: () {},
                          backgroundColor: primaryColor.withOpacity(0.15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        '+ Add More Dates',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.darkPurple,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                    _sectionTitle('Select Day Type'),
                    const SizedBox(height: 12),

                    /// Cards
                    _dayTypeCard(
                      index: 0,
                      title: 'Working Day',
                      subtitle: 'Field work with visits',
                      helper: 'HQ: Multiple | Ex-HQ/OS: Single',
                      icon: Icons.business,
                      gradientColors: [
                        const Color(0xFFE8D5F2),
                        const Color(0xFFD4B5E8),
                      ],
                      iconBgColor: AppColors.darkPurple,
                    ),
                    const SizedBox(height: 12),
                    _dayTypeCard(
                      index: 1,
                      title: 'Non-Working Day',
                      subtitle: 'Training, conference, CME',
                      helper: 'Single date only',
                      icon: Icons.menu_book,
                      gradientColors: [
                        const Color(0xFFE3F2FD),
                        const Color(0xFFBBDEFB),
                      ],
                      iconBgColor: Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    _dayTypeCard(
                      index: 2,
                      title: 'Leave',
                      subtitle: 'Planned or unplanned leave',
                      helper: 'Multiple dates allowed',
                      icon: Icons.calendar_view_month,
                      gradientColors: [
                        const Color(0xFFFFE0B2),
                        const Color(0xFFFFCC80),
                      ],
                      iconBgColor: Colors.orange,
                    ),

                    const SizedBox(height: 25),

                    /// Note
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: Colors.black54,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Note: Date selection rules vary by day type',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            /// Bottom Button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    switch (selectedIndex) {
                      case 0: // Working Day
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const WorkingDayLocationScreen(),
                          ),
                        );
                        break;
                      case 1: // Non-Working Day
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NonWorkingDayScreen(),
                          ),
                        );
                        break;
                      case 2: // Leave
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LeaveTypeScreen(),
                          ),
                        );
                        break;
                    }
                  },
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ---------- Widgets ----------

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
    );
  }

  Widget _dayTypeCard({
    required int index,
    required String title,
    required String subtitle,
    required String helper,
    required IconData icon,
    required List<Color> gradientColors,
    required Color iconBgColor,
  }) {
    final bool selected = selectedIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? primaryColor : Colors.black12,
            width: selected ? 2.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 70,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    helper,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: selected ? primaryColor : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
