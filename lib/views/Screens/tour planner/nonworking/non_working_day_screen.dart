import 'package:flutter/material.dart';
import '/components/color.dart';
import '../contact/select_contacts_screen.dart';

class NonWorkingDayScreen extends StatefulWidget {
  const NonWorkingDayScreen({super.key});

  @override
  State<NonWorkingDayScreen> createState() => _NonWorkingDayScreenState();
}

class _NonWorkingDayScreenState extends State<NonWorkingDayScreen> {
  int selectedDurationIndex = 0; // 0 = Full Day, 1 = Half Day
  int selectedActivityIndex =
      0; // 0 = Training, 1 = Conference, 2 = CME, 3 = Office Work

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
          'Non-Working Day',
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
                    Text(
                      'Single date only',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 24),
                    _sectionTitle('Select Duration'),
                    const SizedBox(height: 12),

                    /// Duration Cards
                    _durationCard(
                      index: 0,
                      title: 'Full Day',
                      subtitle: 'Entire day non-working',
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.withOpacity(0.15),
                          Colors.blue.withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.wb_sunny,
                      iconBgColor: Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    _durationCard(
                      index: 1,
                      title: 'Half Day',
                      subtitle: 'Working + Non-working split',
                      gradient: LinearGradient(
                        colors: [
                          const Color.fromARGB(
                            255,
                            78,
                            26,
                            88,
                          ).withOpacity(0.15),
                          const Color.fromARGB(
                            255,
                            78,
                            18,
                            89,
                          ).withOpacity(0.10),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      icon: Icons.brightness_6,
                      iconBgColor: const Color.fromARGB(255, 75, 24, 84),
                    ),

                    const SizedBox(height: 24),
                    _sectionTitle('Select Activity'),
                    const SizedBox(height: 12),

                    /// Activity Cards
                    _activityCard(
                      index: 0,
                      title: 'Training',
                      subtitle: 'Company or product training',
                      icon: Icons.school,
                    ),
                    const SizedBox(height: 12),
                    _activityCard(
                      index: 1,
                      title: 'Conference',
                      subtitle: 'Medical or business conference',
                      icon: Icons.business_center,
                    ),
                    const SizedBox(height: 12),
                    _activityCard(
                      index: 2,
                      title: 'CME',
                      subtitle: 'Continuing Medical Education',
                      icon: Icons.medical_services,
                    ),
                    const SizedBox(height: 12),
                    _activityCard(
                      index: 3,
                      title: 'Office Work',
                      subtitle: 'Administrative tasks',
                      icon: Icons.computer,
                    ),

                    const SizedBox(height: 25),

                    /// Note
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Sky blue circular background with white "i"
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(
                              255,
                              116,
                              174,
                              201,
                            ), // sky blue
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'i',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Note: Activity list may vary by company',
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

  Widget _durationCard({
    required int index,
    required String title,
    required String subtitle,
    required LinearGradient gradient,
    required IconData icon,
    required Color iconBgColor,
  }) {
    final bool selected = selectedDurationIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        setState(() {
          selectedDurationIndex = index;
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

  Widget _activityCard({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final bool selected = selectedActivityIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        setState(() {
          selectedActivityIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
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
                color: Colors.blue,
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
