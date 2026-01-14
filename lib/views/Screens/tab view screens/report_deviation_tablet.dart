import 'package:flutter/material.dart';
import '/components/app_text_styles.dart';

class ReportDeviationSheetTablet extends StatefulWidget {
  const ReportDeviationSheetTablet({super.key});

  @override
  State<ReportDeviationSheetTablet> createState() =>
      _ReportDeviationSheetTabletState();
}

class _ReportDeviationSheetTabletState
    extends State<ReportDeviationSheetTablet> {
  int selectedTab = 0;
  String selectedLocation = 'Mysore';
  final TextEditingController reasonCtrl = TextEditingController();

  final Map<String, bool> selectedDoctors = {
    'Dr. Suresh Gowda': true,
    'Dr. Lakshmi Devi': true,
    'Dr. Ramesh Rao': false,
    'Dr. Kavitha Murthy': true,
  };

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.fromLTRB(40, 100, 40, 60),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxHeight = MediaQuery.of(context).size.height * 0.85;
              return ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: maxHeight,
                  maxWidth: 900, // Max width for tablet
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _header(context),
                      const Divider(
                        height: 20,
                        thickness: 2,
                        color: Colors.orange,
                      ),
                      const SizedBox(height: 20),

                      // Two-column layout for tablet
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left column - Location and Tabs
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _locationDropdown(),
                                const SizedBox(height: 16),
                                _tabBar(),
                                const SizedBox(height: 16),
                                _doctorList(),
                                const SizedBox(height: 20),

                                _reasonSection(),
                                const SizedBox(height: 20),
                                _footerButtons(context),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ───────────────── HEADER ─────────────────
  Widget _header(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Report Deviation',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange,
                size: 24,
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        const Text(
          'Dec 20, 2025',
          style: TextStyle(
            fontSize: 14,
            color: Color.fromARGB(255, 88, 86, 86),
          ),
        ),
        IconButton(
          iconSize: 24,
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  // ───────────────── LOCATION ─────────────────
  Widget _locationDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'DEVIATION LOCATION',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: selectedLocation,
          items: ['Mysore', 'Bangalore', 'Mandya']
              .map(
                (e) => DropdownMenuItem<String>(
                  value: e,
                  child: Text(
                    e,
                    style: const TextStyle(
                      color: Colors.black, // 👈 dropdown item color
                      fontSize: 16,
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: (val) => setState(() => selectedLocation = val!),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.location_on, size: 24),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black, // 👈 selected value color
          ),
        ),

        const SizedBox(height: 8),
        const Text(
          'Area: Vijayanagar, Kuvempunagar',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }

  // ───────────────── TABS ─────────────────
  Widget _tabBar() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _tabItem('Doctors (4)', 0),
          _tabItem('Retailers (3)', 1),
          _tabItem('Stockists (2)', 2),
        ],
      ),
    );
  }

  Widget _tabItem(String title, int index) {
    final bool selected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF4A3B64) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : Colors.black54,
            ),
          ),
        ),
      ),
    );
  }

  // ───────────────── LIST ─────────────────
  Widget _doctorList() {
    return Column(
      children: [
        _doctorTile('Dr. Suresh Gowda', 'City Hospital | General Physician'),
        _doctorTile('Dr. Lakshmi Devi', 'Mysore Medical | Gynecologist'),
        _doctorTile('Dr. Ramesh Rao', 'JSS Hospital | Pediatrician'),
        _doctorTile('Dr. Kavitha Murthy', 'Apollo Spectra | ENT Specialist'),
      ],
    );
  }

  Widget _doctorTile(String name, String sub) {
    final bool isSelected = selectedDoctors[name] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? const Color(0xFF4A3B64) : Colors.grey.shade300,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Checkbox(
            value: isSelected,
            onChanged: (val) {
              setState(() {
                selectedDoctors[name] = val!;
              });
            },
            activeColor: const Color(0xFF4A3B64),
          ),
          const CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xFFEDE7F6),
            child: Icon(Icons.person, color: Color(0xFF4A3B64), size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sub,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 51, 51, 51),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────── REASON ─────────────────
  Widget _reasonSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'REASON SECTION',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),

        const Text(
          'Reason for Deviation*',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 10),

        TextField(
          controller: reasonCtrl,
          minLines: 4,
          maxLines: 6,
          maxLength: 500,
          buildCounter:
              (
                context, {
                required currentLength,
                required isFocused,
                required maxLength,
              }) => null, // ✅ remove default counter
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(16),
            hintText: 'Enter reason for deviation...',
            hintStyle: const TextStyle(fontSize: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          style: const TextStyle(fontSize: 15),
          onChanged: (_) {
            setState(() {}); // 👈 refresh counter
          },
        ),

        // 👇 custom counter (BOTTOM RIGHT)
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '${reasonCtrl.text.length}/500',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ),
      ],
    );
  }

  /*Widget _reasonSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'REASON SECTION',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),

        const Text(
          'Reason for Deviation*',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 10),

        TextField(
          controller: reasonCtrl,
          minLines: 4, // 👈 natural height
          maxLines: 6,
          maxLength: 500,
          buildCounter:
              (
                // 👈 removes counter space
                context, {
                required currentLength,
                required isFocused,
                required maxLength,
              }) => null,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(16),
            hintText: 'Enter reason for deviation...',
            hintStyle: const TextStyle(fontSize: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          style: const TextStyle(fontSize: 15),
        ),
      ],
    );
  }*/

  /*  Widget _reasonSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'REASON SECTION',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        const Text(
          'Reason for Deviation*',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 200, // Larger text area for tablet
          child: TextField(
            controller: reasonCtrl,
            maxLines: 4,
            maxLength: 500,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.all(16),
              hintText: 'Enter reason for deviation...',
              hintStyle: const TextStyle(fontSize: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            style: const TextStyle(fontSize: 15),
          ),
        ),
      ],
    );
  }*/

  // ───────────────── FOOTER ─────────────────
  Widget _footerButtons(BuildContext context) {
    final int selectedCount = selectedDoctors.values.where((v) => v).length;

    return SizedBox(
      width: double.infinity, // 👈 take full screen width
      child: Row(
        children: [
          // Cancel
          Expanded(
            child: SizedBox(
              height: 56,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    color: Color.fromARGB(255, 121, 120, 118),
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Submit
          Expanded(
            child: SizedBox(
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Submit Deviation',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$selectedCount selected',
                      style: const TextStyle(
                        color: Color.fromARGB(255, 246, 242, 237),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
