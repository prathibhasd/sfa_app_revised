import 'package:flutter/material.dart';
import '/components/color.dart';

class SelectExHqCitiesTabletScreen extends StatelessWidget {
  const SelectExHqCitiesTabletScreen({super.key});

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
          'Select Ex HQ Cities',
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
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFEDEAF6),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Text(
            'Select one or more cities for Ex HQ tours.\nEach city requires a separate date.',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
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
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 20),

        /// SELECTED HEADER
        Row(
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
            _SelectedChip(label: 'Tumkur'),
            _SelectedChip(label: 'Sira'),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          '2 cities selected',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _rightPanel(bool isPortrait, BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final cardHeight = isPortrait
        ? screenHeight *
              0.7 // 70% of screen height in portrait
        : screenHeight * 0.75; // 75% of screen height in landscape

    return Container(
      height: cardHeight, // ⭐ Responsive fixed height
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

          /// 👇 Scrollable GridView with grey scrollbar
          Expanded(
            child: RawScrollbar(
              thumbVisibility: true,
              thickness: 8,
              radius: const Radius.circular(10),
              thumbColor: Colors.grey.shade400,
              trackVisibility: false, // ⭐ No track, only thumb
              child: GridView.count(
                padding: const EdgeInsets.only(
                  right: 12,
                ), // Space for scrollbar
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isPortrait ? 2.8 : 3.5,
                children: const [
                  _CityCard(
                    title: 'Tumkur',
                    subtitle: 'Central Karnataka Zone',
                  ),
                  _CityCard(title: 'Sira', subtitle: 'Tumkur District'),
                  _CityCard(
                    title: 'Chikkaballapur',
                    subtitle: 'North East Zone',
                  ),
                  _CityCard(title: 'Kolar', subtitle: 'Eastern Zone'),
                  _CityCard(title: 'Ramanagara', subtitle: 'South Zone'),
                  _CityCard(title: 'Nelamangala', subtitle: 'North West Zone'),
                  _CityCard(title: 'Doddaballapur', subtitle: 'North Zone'),
                  _CityCard(title: 'Devanahalli', subtitle: 'Airport Zone'),
                  _CityCard(title: 'Anekal', subtitle: 'South East Zone'),
                  _CityCard(title: 'Hoskote', subtitle: 'East Zone'),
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

          /// 👇 Scrollable content only
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: isPortrait ? 2.8 : 3.5,
              children: const [
                _CityCard(title: 'Tumkur', subtitle: 'Central Karnataka Zone'),
                _CityCard(title: 'Sira', subtitle: 'Tumkur District'),
                _CityCard(title: 'Chikkaballapur', subtitle: 'North East Zone'),
                _CityCard(title: 'Kolar', subtitle: 'Eastern Zone'),
                _CityCard(title: 'Ramanagara', subtitle: 'South Zone'),
                _CityCard(title: 'Nelamangala', subtitle: 'North West Zone'),
                _CityCard(title: 'Doddaballapur', subtitle: 'North Zone'),
                _CityCard(title: 'Devanahalli', subtitle: 'Airport Zone'),
              ],
            ),
          ),
        ],
      ),
    );
  }*/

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
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Available Cities',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Flexible(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Calculate the appropriate childAspectRatio based on available space
                double aspectRatio = isPortrait ? 2.8 : 3.5;

                return GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: aspectRatio,
                  physics: const ClampingScrollPhysics(),
                  children: const [
                    _CityCard(
                      title: 'Tumkur',
                      subtitle: 'Central Karnataka Zone',
                      checked: true,
                    ),
                    _CityCard(
                      title: 'Sira',
                      subtitle: 'Tumkur District',
                      checked: true,
                    ),
                    _CityCard(
                      title: 'Chikkaballapur',
                      subtitle: 'North East Zone',
                    ),
                    _CityCard(title: 'Kolar', subtitle: 'Eastern Zone'),
                    _CityCard(title: 'Ramanagara', subtitle: 'South Zone'),
                    _CityCard(
                      title: 'Nelamangala',
                      subtitle: 'North West Zone',
                    ),
                    _CityCard(title: 'Doddaballapur', subtitle: 'North Zone'),
                    _CityCard(title: 'Devanahalli', subtitle: 'Airport Zone'),
                  ],
                );
              },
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
      label: Text(label, style: const TextStyle(color: Colors.white)),
      deleteIcon: const Icon(Icons.close, color: Colors.white, size: 18),
      onDeleted: () {},
      backgroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(
          color: checked ? AppColors.primary : Colors.grey.shade300,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Transform.scale(
            scale: 0.9,
            child: Checkbox(
              value: checked,
              onChanged: (_) {},
              activeColor: AppColors.primary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
