import 'package:flutter/material.dart';
import '/components/color.dart';

class SelectOsCitiesTabletScreen extends StatelessWidget {
  const SelectOsCitiesTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isPortrait = size.height > size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),

      /// APP BAR
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Select OS Cities',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(radius: 18),
          ),
        ],
      ),

      /// BODY
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// MAIN CONTENT
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// LEFT PANEL
                  SizedBox(
                    width: isPortrait ? size.width * 0.42 : size.width * 0.35,
                    child: _leftPanel(),
                  ),
                  const SizedBox(width: 20),

                  /// RIGHT PANEL
                  Expanded(child: _rightPanel(isPortrait, context)),
                ],
              ),
            ),

            /// BOTTOM ACTIONS
            _bottomActions(),
          ],
        ),
      ),
    );
  }

  // ---------------- LEFT PANEL ----------------
  Widget _leftPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// INFO
        Container(
          width: double.infinity, // 👈 forces full left panel width
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF2FB),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Text(
            'Select one or more outstation cities.\nEach city requires a separate date.',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),

        /* Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF2FB),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Text(
            'Select one or more outstation cities.\nEach city requires a separate date.',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),*/
        const SizedBox(height: 16),

        /// SEARCH
        TextField(
          decoration: InputDecoration(
            hintText: 'Search cities...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 20),

        /// SELECTED HEADER
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TITLE ROW
              Row(
                children: const [
                  Text(
                    'Selected Cities',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.keyboard_arrow_down),
                ],
              ),

              const SizedBox(height: 12),

              /// SELECTED CHIPS
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _SelectedChip(label: 'Mysore'),
                  _SelectedChip(label: 'Madikeri'),
                ],
              ),

              const SizedBox(height: 10),

              /// COUNT
              const Text(
                '2 cities selected',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        /* Row(
          children: const [
            Text(
              'Selected Cities',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Icon(Icons.keyboard_arrow_down),
          ],
        ),
        const SizedBox(height: 12),

        /// SELECTED CHIPS
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _SelectedChip(label: 'Mysore'),
            _SelectedChip(label: 'Madikeri'),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          '2 cities selected',
          style: TextStyle(fontSize: 15, color: Colors.black54),
        ),*/
      ],
    );
  }

  // ---------------- RIGHT PANEL ----------------
  Widget _rightPanel(bool isPortrait, BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final cardHeight = isPortrait
        ? screenHeight *
              0.6 // 70% of screen height in portrait
        : screenHeight * 0.75; // 75% of screen height in landscape

    return Container(
      height: cardHeight, // ⭐ Fixed height
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Available Cities',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          /// 👇 GRID with grey scrollbar
          Expanded(
            child: RawScrollbar(
              thumbVisibility: true, // ⭐ Always show scrollbar
              thickness: 8, // ⭐ Scrollbar width
              radius: const Radius.circular(10), // ⭐ Rounded scrollbar
              thumbColor: Colors.grey.shade400, // ⭐ Grey color
              trackVisibility: false, // ⭐ No track background
              child: GridView.count(
                padding: const EdgeInsets.only(
                  right: 12,
                ), // ⭐ Space for scrollbar
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isPortrait ? 3.4 : 3.8,
                children: const [
                  _CityCard(
                    title: 'Mysore',
                    subtitle: 'Southern Zone',
                    checked: true,
                  ),
                  _CityCard(
                    title: 'Madikeri',
                    subtitle: 'Coorg District',
                    checked: true,
                  ),
                  _CityCard(title: 'Mangalore', subtitle: 'Coastal Zone'),
                  _CityCard(title: 'Udupi', subtitle: 'Coastal North'),
                  _CityCard(title: 'Hassan', subtitle: 'Malnad Region'),
                  _CityCard(title: 'Shimoga', subtitle: 'Central Malnad'),
                  _CityCard(title: 'Hubli', subtitle: 'North Karnataka'),
                  _CityCard(title: 'Belgaum', subtitle: 'Border Region'),
                  _CityCard(title: 'Gulbarga', subtitle: 'North East Region'),
                  _CityCard(title: 'Bijapur', subtitle: 'North Region'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  /* Widget _rightPanel(bool isPortrait) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Available Cities',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          /// GRID
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: isPortrait ? 3.4 : 3.8,
              children: const [
                _CityCard(
                  title: 'Mysore',
                  subtitle: 'Southern Zone',
                  checked: true,
                ),
                _CityCard(
                  title: 'Madikeri',
                  subtitle: 'Coorg District',
                  checked: true,
                ),
                _CityCard(title: 'Mangalore', subtitle: 'Coastal Zone'),
                _CityCard(title: 'Udupi', subtitle: 'Coastal North'),
                _CityCard(title: 'Hassan', subtitle: 'Malnad Region'),
                _CityCard(title: 'Shimoga', subtitle: 'Central Malnad'),
                _CityCard(title: 'Hubli', subtitle: 'North Karnataka'),
                _CityCard(title: 'Belgaum', subtitle: 'Border Region'),
                _CityCard(title: 'Gulbarga', subtitle: 'North East Region'),
                _CityCard(title: 'Bijapur', subtitle: 'North Region'),
              ],
            ),
          ),
        ],
      ),
    );
  }*/

  // ---------------- BOTTOM ACTIONS ----------------
  Widget _bottomActions() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.darkPurple),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
            ),
            child: const Text(
              'Clear All',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 14),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.darkPurple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
            ),
            child: const Text(
              'Confirm Selection',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- COMPONENTS ----------------
class _SelectedChip extends StatelessWidget {
  final String label;
  const _SelectedChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: const TextStyle(color: Color.fromARGB(255, 8, 8, 8)),
      ),
      deleteIcon: const Icon(
        Icons.close,
        color: Color.fromARGB(255, 5, 5, 5),
        size: 18,
      ),
      onDeleted: () {},
      backgroundColor: const Color(0xFFF59E42),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    );
  }
}

class _CityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool checked;

  const _CityCard({
    required this.title,
    required this.subtitle,
    this.checked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: checked ? AppColors.primary : Colors.grey.shade300,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: checked,
            onChanged: (_) {},
            activeColor: AppColors.primary,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$title - $subtitle',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
