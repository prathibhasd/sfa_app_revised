import 'package:flutter/material.dart';
import '/components/color.dart';
import '../ex_hq/select_ex_hq_cities_tablet.dart';
import '../os_cities/select_os_cities_tablet_screen.dart';
import '../contact/select_contact_tab.dart';

class SelectLocationTablet extends StatefulWidget {
  const SelectLocationTablet({super.key});

  @override
  State<SelectLocationTablet> createState() => _SelectLocationTabletState();
}

class _SelectLocationTabletState extends State<SelectLocationTablet> {
  DateTime? selectedDate;
  bool multiDate = false;
  int selectedCard = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2F7),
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
          'Select Location',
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
                'Step 1 of 3',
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

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min, // 🔑
          children: [
            /// PANELS ROW (NO Expanded)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// LEFT PANEL — CALENDAR
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: _cardDecoration(),
                    child: _calendarPanel(),
                  ),
                ),

                const SizedBox(width: 16),

                /// RIGHT PANEL — LOCATION CARDS
                Expanded(flex: 6, child: _locationPanel()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LEFT PANEL
  // ---------------------------------------------------------------------------

  Widget _calendarPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// CARD
        Container(
          padding: const EdgeInsets.all(16),
          decoration: _cardDecoration(),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Select Date(s)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                    _monthHeader(),
                    const SizedBox(height: 12),

                    _calendarGrid(),

                    const Divider(height: 32),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Select Multiple Dates',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Switch(
                          value: multiDate,
                          activeColor: const Color(0xFF2C153F),
                          onChanged: (v) => setState(() => multiDate = v),
                        ),
                      ],
                    ),

                    TextButton(
                      onPressed: () => setState(() => selectedDate = null),
                      child: const Text('Clear Selection'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        /// INFO TEXT — OUTSIDE CARD ✅
        const SizedBox(height: 8),
        const Text(
          'ℹ Multiple dates available for HQ only',
          style: TextStyle(
            fontSize: 14,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _monthHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Icon(Icons.chevron_left),
        Text('December 2024', style: TextStyle(fontWeight: FontWeight.w600)),
        Icon(Icons.chevron_right),
      ],
    );
  }

  Widget _calendarGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 31,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
      ),
      itemBuilder: (context, index) {
        final day = index + 1;
        final selected = selectedDate?.day == day;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedDate = DateTime(2024, 12, day);
            });
          },
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF2C153F) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$day',
              style: TextStyle(color: selected ? Colors.white : Colors.black),
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT PANEL
  // ---------------------------------------------------------------------------
  Widget _locationPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min, // ⭐ IMPORTANT
      children: [
        Text(
          'Select Tour Location',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),

        _locationCard(
          index: 0,
          title: 'HQ - Bangalore',
          subtitle: 'Territory: South East Zone, Bangalore Urban',
          badge: 'Multiple dates allowed',
          icon: Icons.apartment,
        ),
        _locationCard(
          index: 1,
          title: 'Ex HQ - Tumkur, Sira',
          subtitle: 'Territory: Central Karnataka Zone, Tumkur District',
          badge: 'Single date only',
          icon: Icons.map,
        ),
        _locationCard(
          index: 2,
          title: 'OS - Mysore, Madikeri',
          subtitle: 'Territory: Southern Zone, Mysore and Coorg',
          badge: 'Single date only',
          icon: Icons.flight,
        ),

        const SizedBox(height: 12),

        _continueAction(), // ✅ NOW it sits right after cards
      ],
    );
  }

  Widget _continueAction() {
    return Padding(
      padding: const EdgeInsets.only(top: 12), // tight spacing
      child: Align(
        alignment: Alignment.centerRight,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SelectContactsTabletScreen(),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkPurple,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          ),
          child: const Text(
            'Continue',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _locationCard({
    required int index,
    required String title,
    required String subtitle,
    required String badge,
    required IconData icon,
  }) {
    final selected = selectedCard == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCard = index;
        });

        _handleLocationNavigation(index);
      },
      //onTap: () => setState(() => selectedCard = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: _cardDecoration(
          borderColor: selected ? const Color(0xFF2C153F) : Colors.transparent,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFEDE7F6),
              child: Icon(icon, color: const Color(0xFF2C153F)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE7F6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF2C153F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleLocationNavigation(int index) {
    switch (index) {
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SelectExHqCitiesTabletScreen(),
          ),
        );
        break;

      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SelectOsCitiesTabletScreen()),
        );
        break;
    }
  }

  // ---------------------------------------------------------------------------
  BoxDecoration _cardDecoration({Color borderColor = Colors.transparent}) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: borderColor, width: 1.5),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
      ],
    );
  }
}
