import 'package:flutter/material.dart';
import '/components/color.dart';
import '../summary/tour_summary_screen.dart';

class SelectContactsScreen extends StatefulWidget {
  const SelectContactsScreen({Key? key}) : super(key: key);

  @override
  State<SelectContactsScreen> createState() => _SelectContactsScreenState();
}

class _SelectContactsScreenState extends State<SelectContactsScreen> {
  int selectedTabIndex = 0;

  /// multi-select contacts
  final Set<int> selectedContacts = {0, 2, 4, 6, 8};

  int get selectedContactCount => selectedContacts.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          'Select Contacts',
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
            Padding(padding: const EdgeInsets.all(16), child: _topInfoCard()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _searchBar(),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
              child: _tabs(),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: _selectionCountChip(),
              ),
            ),

            /// CONTACT LIST
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return ContactCard(
                    name: 'Dr. Rajesh $index',
                    role: 'Cardiologist',
                    organization: 'Apollo Hospital',
                    lastVisit: 'Nov 20, 2023',
                    isSelected: selectedContacts.contains(index),
                    onTap: () {
                      setState(() {
                        if (selectedContacts.contains(index)) {
                          selectedContacts.remove(index);
                        } else {
                          selectedContacts.add(index);
                        }
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// FLOATING COUNT
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.darkPurple,
        onPressed: () {},
        child: Text(
          '$selectedContactCount',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      /// CONTINUE BUTTON
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: SizedBox(
            height: 56,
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
                  MaterialPageRoute(builder: (_) => TourSummaryScreen()),
                );
              },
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
        ),
      ),
    );
  }

  // ---------------- UI PARTS ----------------
  Widget _topInfoCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start, // ✅ change
        children: [
          const SizedBox(width: 20), // ✅ little space before HQ

          Row(
            children: const [
              Icon(Icons.location_city, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Text(
                'HQ - Bangalore',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),

          const SizedBox(width: 16), // spacing before divider

          Container(width: 1, height: 40, color: Colors.grey),

          const SizedBox(width: 16), // spacing after divider

          Row(
            children: const [
              Icon(Icons.calendar_today, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Text(
                'Dec 15',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /* Widget _topInfoCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // LOCATION
          Row(
            children: const [
              Icon(Icons.location_city, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Text(
                'HQ - Bangalore',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),

          const SizedBox(width: 12), // 👈 spacing before divider
          // DIVIDER
          Container(width: 1, height: 32, color: Colors.grey),

          const SizedBox(width: 12), // 👈 spacing after divider
          // DATE
          Row(
            children: const [
              Icon(Icons.calendar_today, color: AppColors.darkPurple),
              SizedBox(width: 8),
              Text(
                'Dec 15',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }*/

  Widget _searchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 247, 245, 246),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search contacts...',
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 247, 245, 246),
            // color: const Color.fromARGB(255, 243, 220, 240),
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _tabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _tabItem('Doctors', 0),
        _tabItem('Retailers', 1),
        _tabItem('Stockists', 2),
      ],
    );
  }

  Widget _tabItem(String title, int index) {
    final bool isSelected = selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTabIndex = index),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? AppColors.darkPurple : Colors.grey,
            ),
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 60,
              color: AppColors.darkPurple,
            ),
        ],
      ),
    );
  }

  Widget _selectionCountChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        // color: const Color.fromARGB(255, 243, 220, 240),
        color: const Color.fromARGB(255, 247, 245, 246),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        '$selectedContactCount contacts selected',
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }
}

/// ---------------- CONTACT CARD ----------------

class ContactCard extends StatelessWidget {
  final String name;
  final String role;
  final String organization;
  final String lastVisit;
  final bool isSelected;
  final VoidCallback onTap;

  const ContactCard({
    super.key,
    required this.name,
    required this.role,
    required this.organization,
    required this.lastVisit,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.white : Colors.white,
          //color: isSelected ? AppColors.white.withOpacity(0.06) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.darkPurple : Colors.grey.shade300,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.grey.shade200,
              child: const Icon(Icons.person, color: Colors.grey),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    role,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    organization,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    'Last visit: $lastVisit',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isSelected ? AppColors.darkPurple : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
