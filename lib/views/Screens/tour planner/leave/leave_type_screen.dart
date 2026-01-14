import 'package:flutter/material.dart';
import '/components/color.dart';
import '../contact/select_contacts_screen.dart';

class LeaveTypeScreen extends StatefulWidget {
  const LeaveTypeScreen({super.key});

  @override
  State<LeaveTypeScreen> createState() => _LeaveTypeScreenState();
}

class _LeaveTypeScreenState extends State<LeaveTypeScreen> {
  int selectedIndex = 0;

  final Color primaryColor = const Color(0xFF3A1D5C);
  final Color bgColor = const Color(0xFFF4F4F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.darkPurple,
        toolbarHeight: 80,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: false,
        titleSpacing: 0,
        title: const Text(
          'Leave',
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
                'Step 2 of 3',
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

                    /// Date Chips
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
                        Chip(
                          label: const Text('Dec 16'),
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
                    const SizedBox(height: 4),
                    Text(
                      'Multiple dates allowed',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 24),
                    _sectionTitle('Select Leave Type'),
                    const SizedBox(height: 12),

                    /// Leave Type Cards
                    _leaveCard(
                      index: 0,
                      title: 'Planned Leave',
                      subtitle: 'Pre-approved planned leave',
                      gradient: LinearGradient(
                        colors: [
                          Colors.orange.withOpacity(0.15),
                          Colors.orange.withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.calendar_today,
                      iconBgColor: Colors.orange,
                    ),
                    const SizedBox(height: 12),
                    _leaveCard(
                      index: 1,
                      title: 'Sick Leave',
                      subtitle: 'Medical or health-related',
                      gradient: LinearGradient(
                        colors: [
                          Colors.red.withOpacity(0.15),
                          Colors.red.withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.medical_services,
                      iconBgColor: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    _leaveCard(
                      index: 2,
                      title: 'Casual Leave',
                      subtitle: 'Short-term personal leave',
                      gradient: LinearGradient(
                        colors: [
                          Colors.amber.withOpacity(0.15),
                          Colors.amber.withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.sentiment_satisfied,
                      iconBgColor: Colors.amber,
                    ),
                    const SizedBox(height: 12),
                    _leaveCard(
                      index: 3,
                      title: 'Emergency Leave',
                      subtitle: 'Urgent circumstances',
                      gradient: LinearGradient(
                        colors: [
                          Colors.purple.withOpacity(0.15),
                          Colors.purple.withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.warning,
                      iconBgColor: Colors.purple,
                    ),
                    const SizedBox(height: 12),
                    _leaveCard(
                      index: 4,
                      title: 'Vacation Leave',
                      subtitle: 'Extended vacation',
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.withOpacity(0.15),
                          Colors.green.withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.beach_access,
                      iconBgColor: Colors.green,
                    ),
                    const SizedBox(height: 12),
                    _leaveCard(
                      index: 5,
                      title: 'Other Leave',
                      subtitle: 'Custom leave reason',
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.withOpacity(0.15),
                          Colors.blue.withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.more_horiz,
                      iconBgColor: Colors.blue,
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
                            'Note: Leave types may vary by company policy',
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SelectContactsScreen()),
                    );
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

  Widget _leaveCard({
    required int index,
    required String title,
    required String subtitle,
    required LinearGradient gradient,
    required IconData icon,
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
          gradient: gradient,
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
              height: 56,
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
