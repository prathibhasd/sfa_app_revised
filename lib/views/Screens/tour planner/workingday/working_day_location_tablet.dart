import 'package:flutter/material.dart';
import '/components/color.dart';
import '../contact/select_contact_tab.dart';
import '../location/select_location_tablet.dart';

class WorkingDayLocationTablet extends StatefulWidget {
  const WorkingDayLocationTablet({super.key});

  @override
  State<WorkingDayLocationTablet> createState() =>
      _WorkingDayLocationTabletState();
}

class _WorkingDayLocationTabletState extends State<WorkingDayLocationTablet> {
  DateTime? selectedDate;
  bool multiDate = true; // ON by default for working day
  int selectedCard = 0; // HQ - Bangalore selected by default

  // Responsive font scaling
  double _scaledFont(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    final scale = (width / 1024).clamp(1.0, 1.4);
    return baseSize * scale;
  }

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
        title: Builder(
          builder: (context) => Text(
            'Working Day',
            style: TextStyle(
              color: Colors.white,
              fontSize: _scaledFont(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Builder(
                builder: (context) => Text(
                  'Step 2 of 3',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: _scaledFont(context, 14),
                    fontWeight: FontWeight.w500,
                  ),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: _cardDecoration(),
                    child: _calendarPanel(),
                  ),
                ),
                const SizedBox(width: 16),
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
                    Builder(
                      builder: (context) => Text(
                        'Select Date(s)',
                        style: TextStyle(
                          fontSize: _scaledFont(context, 18),
                          fontWeight: FontWeight.w600,
                        ),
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
                        Builder(
                          builder: (context) => Text(
                            'Select Multiple Dates',
                            style: TextStyle(
                              fontSize: _scaledFont(context, 14),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Switch(
                          value: multiDate,
                          activeColor: const Color(0xFF2C153F),
                          onChanged: (v) => setState(() => multiDate = v),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => setState(() => selectedDate = null),
                      child: Builder(
                        builder: (context) => Text(
                          'Clear Selection',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: AppColors.darkPurple,
                            fontSize: _scaledFont(context, 14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Builder(
          builder: (context) => Text(
            'Multiple dates available for HQ only',
            style: TextStyle(
              fontSize: _scaledFont(context, 14),
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _monthHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.chevron_left),
        Builder(
          builder: (context) => Text(
            'December 2024',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: _scaledFont(context, 16),
            ),
          ),
        ),
        const Icon(Icons.chevron_right),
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
            child: Builder(
              builder: (context) => Text(
                '$day',
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black,
                  fontSize: _scaledFont(context, 14),
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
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
      mainAxisSize: MainAxisSize.min,
      children: [
        Builder(
          builder: (context) => Text(
            'Select Tour Location',
            style: TextStyle(
              fontSize: _scaledFont(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _locationCard(
          index: 0,
          title: 'HQ - Bangalore',
          subtitle: 'Territory: South East Zone, Bangalore Urban',
          badge: 'Multiple dates allowed',
          icon: Icons.apartment,
          iconColor: const Color(0xFF2C153F),
          iconBg: const Color(0xFFEDE7F6),
          badgeBg: const Color(0xFF2C153F),
          badgeTextColor: Colors.white,
          isSelected: true,
        ),
        _locationCard(
          index: 1,
          title: 'Ex HQ - Tumkur, Sira',
          subtitle: 'Territory: Central Karnataka Zone, Tumkur District',
          badge: 'Single date only',
          icon: Icons.map,
          iconColor: const Color(0xFF1E88E5),
          iconBg: const Color(0xFFE3F2FD),
          badgeBg: Colors.grey.shade300,
          badgeTextColor: Colors.black87,
          isSelected: false,
        ),
        _locationCard(
          index: 2,
          title: 'OS - Mysore, Madikeri',
          subtitle: 'Territory: Southern Zone, Mysore and Coorg',
          badge: 'Single date only',
          icon: Icons.flight,
          iconColor: const Color(0xFFF57C00),
          iconBg: const Color(0xFFFFE0B2),
          badgeBg: Colors.grey.shade300,
          badgeTextColor: Colors.black87,
          isSelected: false,
        ),
        const SizedBox(height: 12),
        _continueAction(),
      ],
    );
  }

  Widget _locationCard({
    required int index,
    required String title,
    required String subtitle,
    required String badge,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required Color badgeBg,
    required Color badgeTextColor,
    required bool isSelected,
  }) {
    final selected = selectedCard == index;

    return GestureDetector(
      onTap: () => setState(() => selectedCard = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: selected && isSelected
              ? LinearGradient(
                  colors: [
                    const Color(0xFFEDE7F6).withOpacity(0.3),
                    const Color(0xFFF1E6FF).withOpacity(0.3),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: selected && isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected && isSelected
                ? const Color(0xFF2C153F)
                : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Builder(
                    builder: (context) => Text(
                      title,
                      style: TextStyle(
                        fontSize: _scaledFont(context, 18),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Builder(
                    builder: (context) => Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: _scaledFont(context, 14),
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Builder(
                      builder: (context) => Text(
                        badge,
                        style: TextStyle(
                          fontSize: _scaledFont(context, 12),
                          color: badgeTextColor,
                          fontWeight: FontWeight.w500,
                        ),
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

  Widget _continueAction() {
    return Align(
      alignment: Alignment.centerRight,
      child: Builder(
        builder: (context) => ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SelectLocationTablet()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkPurple,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
          ),
          child: Text(
            'Continue',
            style: TextStyle(
              fontSize: _scaledFont(context, 18),
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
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
