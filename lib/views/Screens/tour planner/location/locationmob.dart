import 'package:flutter/material.dart';
import '/components/color.dart';
import '../contact/select_contacts_screen.dart';
import '../os_cities/select_os_cities_screen.dart';
import '../ex_hq/ex_hq_mob.dart';

class LocationSelectionScreen extends StatefulWidget {
  const LocationSelectionScreen({super.key});

  @override
  State<LocationSelectionScreen> createState() =>
      _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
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

        //leading: const BackButton(color: Colors.white),

        // ✅ left-aligned title
        centerTitle: false,
        titleSpacing: 0,
        title: const Text(
          'Select Location',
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

      /*appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.darkPurple,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Select Location',
          style: TextStyle(color: Colors.white),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Step 1 of 3',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ),
        ],
      ),*/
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
                            /*side: BorderSide(
                              color: primaryColor,
                            ),*/
                            // 👈 adjust radius
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    Text(
                      'Add More Dates',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.lightPurple,
                        fontWeight: FontWeight.w700,
                      ),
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
                    ),
                    const SizedBox(height: 12),
                    _locationCard(
                      index: 1,
                      title: 'Ex HQ - Tumkur, Sira',
                      subtitle: 'Extended headquarters towns',
                      helper: 'Single date only',
                      icon: Icons.map,
                    ),
                    const SizedBox(height: 12),
                    _locationCard(
                      index: 2,
                      title: 'OS - Mysore, Madikeri',
                      subtitle: 'Outstation cities',
                      helper: 'Single date only',
                      icon: Icons.flight_takeoff,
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

  Widget _locationCard({
    required int index,
    required String title,
    required String subtitle,
    required String helper,
    required IconData icon,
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
          color: selected ? primaryColor.withOpacity(0.08) : Colors.white,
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
                color: primaryColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: primaryColor, size: 32),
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
