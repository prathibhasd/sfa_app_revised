import 'package:flutter/material.dart';
import '/components/app_text_styles.dart';

class ReportDeviationSheet extends StatefulWidget {
  const ReportDeviationSheet({super.key});

  @override
  State<ReportDeviationSheet> createState() => _ReportDeviationSheetState();
}

class _ReportDeviationSheetState extends State<ReportDeviationSheet> {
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
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 80, 12, 40), // dialog look
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxHeight =
                MediaQuery.of(context).size.height *
                0.8; // cap the sheet height
            return ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxHeight),
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(context),

                    Divider(height: 12, thickness: 2, color: Colors.orange),

                    const SizedBox(height: 12),
                    _locationDropdown(),
                    const SizedBox(height: 10),
                    _tabBar(),
                    const SizedBox(height: 10),
                    _doctorList(),
                    const SizedBox(height: 12),
                    _reasonSection(),
                    const SizedBox(height: 12),
                    _footerButtons(context),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ───────────────── HEADER ─────────────────
  Widget _header(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Title + icon
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  'Report Deviation',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.reportDeviation(context),
                ),

                /* Text(
                  'Report Deviation',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: width < 360 ? 18 : 20, fontWeight: FontWeight.w600),
                ),*/
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange,
                size: 18,
              ),
            ],
          ),
        ),

        const SizedBox(width: 6),

        // Date
        Text('Dec 20, 2025', style: AppTextStyles.dateText(context)),

        /*Text(
          'Dec 20, 2025',
          style: TextStyle(
            fontSize: width < 360 ? 11 : 12,
            color: const Color.fromARGB(255, 88, 86, 86),
          ),
        ),*/

        // Close button
        IconButton(
          iconSize: 20,
          visualDensity: VisualDensity.compact,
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
          style: AppTextStyles.deviationLocationTitle,
        ),

        /* Text(
          'DEVIATION LOCATION',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),*/
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: selectedLocation,
          items: [
            'Mysore',
            'Bangalore',
            'Mandya',
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (val) => setState(() => selectedLocation = val!),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.location_on),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Area: Vijayanagar, Kuvempunagar',
          style: AppTextStyles.areaInfo,
        ),

        /*Text(
          'Area: Vijayanagar, Kuvempunagar',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),*/
      ],
    );
  }

  // ───────────────── TABS ─────────────────
  Widget _tabBar() {
    return Container(
      padding: const EdgeInsets.all(4),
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
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF4A3B64) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.filterLabelreportdeviation(selected: selected),
            /* style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : Colors.black54,
            ),*/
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
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected
              ? const Color(0xFF4A3B64) // 🟣 Purple when selected
              : Colors.grey.shade300, // Default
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
            backgroundColor: Color(0xFFEDE7F6),
            child: Icon(Icons.person, color: Color(0xFF4A3B64)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.semiBold14,

                  /*  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),*/
                ),
                Text(
                  sub,
                  style: AppTextStyles.semiBold14,
                  /* style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 51, 51, 51),
                  ),*/
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /*Widget _doctorTile(String name, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Checkbox(
            value: selectedDoctors[name],
            onChanged: (val) {
              setState(() {
                selectedDoctors[name] = val!;
              });
            },
            activeColor: const Color(0xFF4A3B64),
          ),
          const CircleAvatar(child: Icon(Icons.person)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(sub, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }*/

  // ───────────────── REASON ─────────────────
  Widget _reasonSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('REASON SECTION', style: AppTextStyles.reasonSectionTitle),

        /* const Text(
          'REASON SECTION',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),*/
        const SizedBox(height: 6),
        const Text('Reason for Deviation*', style: AppTextStyles.reasonLabel),

        /* const Text(
          'Reason for Deviation*',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),*/
        const SizedBox(height: 6),
        SizedBox(
          height: 84, // compact height for 2 lines + padding
          child: TextField(
            controller: reasonCtrl,
            maxLines: 2,
            maxLength: 500,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ),
              hintText: 'Enter reason for deviation...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ───────────────── FOOTER ─────────────────
  Widget _footerButtons(BuildContext context) {
    final int selectedCount = selectedDoctors.values.where((v) => v).length;

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 52, // slightly taller to fit two-line button content
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: AppTextStyles.cancelText),
              /* const Text(
                'Cancel',
                style: const TextStyle(
                  color: Color.fromARGB(255, 121, 120, 118),
                  fontWeight: FontWeight.w700,
                ),
              ),*/
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                elevation: 0,
                side: const BorderSide(color: Colors.orange),
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {},
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Submit Deviation',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 232, 227, 220),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${selectedCount} selected'.replaceFirst('\u007F', ''),
                    style: const TextStyle(
                      color: Color.fromARGB(255, 246, 242, 237),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
