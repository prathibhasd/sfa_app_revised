import 'package:flutter/material.dart';
import '/components/color.dart';

class SelectOSCitiesScreen extends StatefulWidget {
  const SelectOSCitiesScreen({super.key});

  @override
  State<SelectOSCitiesScreen> createState() => _SelectOSCitiesScreenState();
}

class _SelectOSCitiesScreenState extends State<SelectOSCitiesScreen> {
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _cities = [
    {'name': 'Mysore', 'region': 'Southern Zone', 'selected': true},
    {'name': 'Madikeri', 'region': 'Coorg District', 'selected': true},
    {'name': 'Mangalore', 'region': 'Coastal Zone', 'selected': false},
    {'name': 'Udupi', 'region': 'Coastal North', 'selected': false},
    {'name': 'Hassan', 'region': 'Malnad Region', 'selected': false},
    {'name': 'Shimoga', 'region': 'Central Malnad', 'selected': false},
    {'name': 'Hubli', 'region': 'North Karnataka', 'selected': false},
    {'name': 'Belgaum', 'region': 'Border Region', 'selected': false},
    {'name': 'Gulbarga', 'region': 'North East Region', 'selected': false},
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          ' Select OS Cities ',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        centerTitle: false,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoBanner(),
              const SizedBox(height: 16),
              _searchBar(),
              const SizedBox(height: 16),
              _selectedCities(),
              const SizedBox(height: 16),
              const Text(
                '** Available Cities **',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              /// ✅ SAFE SCROLL AREA
              Expanded(child: _availableCitiesList()),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.darkPurple),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Clear All',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkPurple,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D164F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Confirm Selection',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- UI WIDGETS ----------------

  Widget _infoBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEDE7F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.info, color: AppColors.darkPurple),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Select one or more outstation cities. Each city requires a separate date.',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search cities...',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: AppColors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _selectedCities() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            ' ** Selected Cities **',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [_cityChip('Mysore'), _cityChip('Madikeri')],
          ),
          const SizedBox(height: 8),
          const Text('2 cities selected', style: TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _cityChip(String city) {
    return Chip(
      label: Text(city, style: const TextStyle(color: Colors.white)),
      deleteIcon: const Icon(Icons.close, color: Colors.white),
      onDeleted: () {},
      backgroundColor: AppColors.darkPurple,
    );
  }

  Widget _availableCitiesList() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Scrollbar(
        controller: _scrollController, // ✅ FIX
        thumbVisibility: true,
        thickness: 4,
        radius: const Radius.circular(8),
        child: ListView.separated(
          controller: _scrollController,
          itemCount: _cities.length,
          separatorBuilder: (_, __) =>
              Divider(height: 1, color: Colors.grey.shade300),
          itemBuilder: (context, index) {
            final city = _cities[index];
            return _cityRow(city['name'], city['region'], city['selected']);
          },
        ),
      ),
    );
  }

  Widget _cityRow(String city, String region, bool selected) {
    return ListTile(
      leading: Checkbox(
        value: selected,
        onChanged: (_) {},
        activeColor: const Color(0xFF2D164F),
      ),
      title: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black, fontSize: 15),
          children: [
            TextSpan(
              text: city,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            TextSpan(
              text: ' - $region',
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
