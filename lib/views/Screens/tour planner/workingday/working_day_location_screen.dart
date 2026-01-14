import 'package:flutter/material.dart';
import '/components/color.dart';
import '../os_cities/select_os_cities_screen.dart';
import '../ex_hq/ex_hq_mob.dart';
import '../location/locationmob.dart';

class WorkingDayLocationScreen extends StatefulWidget {
  const WorkingDayLocationScreen({super.key});

  @override
  State<WorkingDayLocationScreen> createState() =>
      _WorkingDayLocationScreenState();
}

class _WorkingDayLocationScreenState extends State<WorkingDayLocationScreen> {
  int selectedIndex = 0; // 0 = HQ, 1 = Ex HQ, 2 = OS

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
          'Working Day',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),

        // ✅ right aligned "Step 2 of 3" in white
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Step 2 of 3',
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
                    Row(
                      children: [
                        Chip(
                          label: Text(
                            'Dec 15',
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.2, // 🔑 prevents number clipping
                            ),
                          ),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          onDeleted: () {},

                          backgroundColor: primaryColor.withOpacity(0.15),

                          // 🔑 Increase chip height safely
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          labelPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),

                          // 🔑 Forces proper vertical space
                          visualDensity: VisualDensity.standard,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),

                        /* Chip(
                          label: const Text('Dec 15'),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          onDeleted: () {},
                          backgroundColor: primaryColor.withOpacity(0.15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),*/
                        const Spacer(),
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
                      ],
                    ),

                    const SizedBox(height: 24),
                    _sectionTitle('Select Tour Location'),
                    const SizedBox(height: 12),

                    /// Cards
                    _locationCard(
                      index: 0,
                      title: 'HQ - Bangalore',
                      subtitle: 'Headquarters territory',
                      helper: 'Multiple dates allowed',
                      icon: Icons.location_city,
                      isHq: true,
                    ),
                    const SizedBox(height: 12),
                    _locationCard(
                      index: 1,
                      title: 'Ex HQ - Tumkur, Sira',
                      subtitle: 'Extended headquarters towns',
                      helper: 'Single date only',
                      icon: Icons.route,
                      isHq: false,
                      iconBgColor: Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    _locationCard(
                      index: 2,
                      title: 'OS - Mysore, Madikeri',
                      subtitle: 'Outstation cities',
                      helper: 'Single date only',
                      icon: Icons.flight,
                      isHq: false,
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
                            'Note: Only HQ (Bangalore) tours allow multiple date selection',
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
                      MaterialPageRoute(
                        builder: (_) => const LocationSelectionScreen(),
                      ),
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

  Widget _locationCard({
    required int index,
    required String title,
    required String subtitle,
    required String helper,
    required IconData icon,
    required bool isHq,
    Color? iconBgColor,
  }) {
    final bool selected = selectedIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });

        _onLocationCardTap(index);
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: isHq
              ? LinearGradient(
                  colors: [const Color(0xFFE8D5F2), const Color(0xFFD4B5E8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isHq ? null : Colors.white,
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
                color: isHq
                    ? AppColors.darkPurple
                    : (iconBgColor ?? primaryColor.withOpacity(0.15)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: (isHq || iconBgColor != null)
                    ? Colors.white
                    : primaryColor,
                size: 32,
              ),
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
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isHq ? AppColors.darkPurple : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      helper,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: isHq ? Colors.white : Colors.black87,
                      ),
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

  void _onLocationCardTap(int index) {
    switch (index) {
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SelectExHqCitiesScreen()),
        );
        break;

      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SelectOSCitiesScreen()),
        );
        break;
    }
  }
}
