/*import 'package:flutter/material.dart';
import '/components/color.dart';
import '/views/otp_screens/tour planner/summary/tour_summary_tablet_screen.dart';

class SelectContactsTabletScreen extends StatelessWidget {
  const SelectContactsTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: const [
            Icon(Icons.arrow_back, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Select Contacts',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Step 2 of 3',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter row
          Container(
            color: const Color(0xFFF5F5F5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: _filterRow(),
          ),

          // Main split content (ALWAYS left-right)
          Expanded(child: _mainContent(context)),
        ],
      ),
    );
  }

  Widget _customTabDivider() {
    return Align(
      alignment: Alignment.centerLeft, // 👈 force left
      child: Container(
        margin: const EdgeInsets.only(top: 6),
        width: 900,
        height: 1,
        color: Colors.grey,
        //color: const Color.fromARGB(255, 221, 40, 40),
      ),
    );
  }

  /* Widget _customTabDivider() {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      width: 400, // 👈 reduce width as per UI
      height: 1,
      color: const Color.fromARGB(255, 221, 40, 40),
    );
  }*/

  Widget _filterRow() {
    return Row(
      children: [
        const Text(
          'HQ - Bangalore, Dec 15',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        SizedBox(
          width: 250,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search, size: 20),
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(30),
            color: Colors.white,
          ),
          child: TextButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.filter_list,
              color: Colors.black87,
              size: 20,
            ),
            label: const Text(
              'Filter',
              style: TextStyle(color: Colors.black87),
            ),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
          ),
        ),
        const Spacer(),
        const Text(
          '5 contacts selected',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _mainContent(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// LEFT PANEL (Tabs + Contact Grid)
          Expanded(
            flex: 3,
            child: Column(
              children: [
                // Tabs always visible
                Container(
                  color: Colors.white,
                  child: Column(children: [_tabs(), _customTabDivider()]),
                ),

                // Contact Grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _contactGrid(),
                  ),
                ),
              ],
            ),
          ),

          /// Vertical Divider
          Container(width: 1, color: Colors.grey.shade300),

          /// RIGHT PANEL (Selection Card)
          SizedBox(
            width: 380,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: _selectedContactsSection(
                isPortrait: false, // layout is fixed now
                context: context,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabs() {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: Container(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _tabItem('Doctors', selected: true),
                const SizedBox(width: 32),
                _tabItem('Retailers'),
                const SizedBox(width: 32),
                _tabItem('Stockists'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tabItem(String title, {bool selected = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: selected ? AppColors.darkPurple : Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        if (selected)
          Container(
            height: 3,
            width: 60,
            decoration: BoxDecoration(
              color: AppColors.darkPurple,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }

  /*Widget _contactCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: const NetworkImage(
                    'https://via.placeholder.com/150',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Dr. Rajesh Sharma',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Cardiologist',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Indiranagar Clinic, Bangalore',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Last visit: Dec 1, 2023',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.darkPurple,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 20),
              padding: const EdgeInsets.all(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactGrid({bool isPortrait = false}) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      physics:
          const AlwaysScrollableScrollPhysics(), // Always scrollable to prevent overflow
      gridDelegate: isPortrait
          ? SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              mainAxisExtent:
                  160, // Fixed height for portrait to prevent overflow
            )
          : const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2.5,
            ),
      itemCount: 6,
      itemBuilder: (_, __) => _contactCard(),
    );
  }*/
  Widget _contactCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: const NetworkImage(
                    'https://via.placeholder.com/150',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // ✅ Changed from max to min
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Dr. Rajesh Sharma',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Cardiologist',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Indiranagar Clinic, Bangalore',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Last visit: Dec 1, 2023',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.darkPurple,
                borderRadius: BorderRadius.circular(4),
              ),
              padding: const EdgeInsets.all(4),
              child: const Icon(Icons.check, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactGrid({bool isPortrait = false}) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isPortrait ? 1 : 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        mainAxisExtent: isPortrait
            ? 140
            : 130, // ✅ Fixed height for both orientations
      ),
      itemCount: 6,
      itemBuilder: (_, __) => _contactCard(),
    );
  }

  Widget _selectedContactsSection({
    required bool isPortrait,
    required BuildContext context,
  }) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Selected Contacts (5)',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkPurple,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Clear All',
                  style: TextStyle(color: AppColors.darkPurple),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: 5,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, __) => const _SelectedContactItem(),
          ),
          const SizedBox(height: 16),
          const Divider(thickness: 1, height: 1, color: Colors.grey),
          const SizedBox(height: 16),
          _contactDetailsPreview(),
          const SizedBox(height: 16),
          const Divider(thickness: 1, height: 1, color: Colors.grey),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TourSummaryTabletScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.darkPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Continue',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactDetailsPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contact Details Preview',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: const NetworkImage(
                'https://via.placeholder.com/150',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Dr. Suresh Kumar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'General Physician',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Malleshwaram General Hospital, Bangalore',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Phone: +91 98765 43210',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Email: drsureshkumar@email.com',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SelectedContactItem extends StatelessWidget {
  const _SelectedContactItem();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: const NetworkImage(
            'https://via.placeholder.com/150',
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Dr. Rajesh Sharma - Cardiologist',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}*/
import 'package:flutter/material.dart';
import '/components/color.dart';
import '../summary/tour_summary_tablet_screen.dart';

class SelectContactsTabletScreen extends StatelessWidget {
  const SelectContactsTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: const [
            Icon(Icons.arrow_back, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Select Contacts',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Step 2 of 3',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter row
          Container(
            color: const Color(0xFFF5F5F5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: _filterRow(),
          ),

          // Main content - responsive based on orientation
          Expanded(
            child: OrientationBuilder(
              builder: (context, orientation) {
                final isPortrait = orientation == Orientation.portrait;
                return isPortrait
                    ? _mainContentVertical(context)
                    : _mainContentHorizontal(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _customTabDivider() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(top: 6),
        width: 900,
        height: 1,
        color: Colors.grey,
      ),
    );
  }

  Widget _filterRow() {
    return Row(
      children: [
        const Text(
          'HQ - Bangalore, Dec 15',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        SizedBox(
          width: 250,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search, size: 20),
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(30),
            color: Colors.white,
          ),
          child: TextButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.filter_list,
              color: Colors.black87,
              size: 20,
            ),
            label: const Text(
              'Filter',
              style: TextStyle(color: Colors.black87),
            ),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
          ),
        ),
        const Spacer(),
        const Text(
          '5 contacts selected',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // Horizontal layout for landscape (side-by-side)
  Widget _mainContentHorizontal(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// LEFT PANEL (Tabs + Contact Grid)
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  child: Column(children: [_tabs(), _customTabDivider()]),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _contactGrid(isPortrait: false),
                  ),
                ),
              ],
            ),
          ),

          /// Vertical Divider
          Container(width: 1, color: Colors.grey.shade300),

          /// RIGHT PANEL (Selection Card)
          SizedBox(
            width: 380,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: _selectedContactsSection(
                isPortrait: false,
                context: context,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Vertical layout for portrait (top and bottom)
  Widget _mainContentVertical(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          /// TOP PANEL (Tabs + Contact Grid)
          Column(
            children: [
              Container(
                color: Colors.white,
                child: Column(children: [_tabs(), _customTabDivider()]),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: _contactGrid(isPortrait: true),
              ),
            ],
          ),

          /// Divider comes immediately after grid ✅
          Container(height: 1, color: Colors.grey.shade300),

          /// BOTTOM PANEL
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _selectedContactsSection(
                isPortrait: true,
                context: context,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /* Widget _mainContentVertical(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          /// TOP PANEL (Tabs + Contact Grid)
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  child: Column(children: [_tabs(), _customTabDivider()]),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _contactGrid(isPortrait: true),
                  ),
                ),
              ],
            ),
          ),

          /// Horizontal Divider
          Container(height: 1, color: Colors.grey.shade300),

          /// BOTTOM PANEL (Selection Card)
          Expanded(
            flex: 1,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: _selectedContactsSection(
                isPortrait: true,
                context: context,
              ),
            ),
          ),
        ],
      ),
    );
  }*/

  Widget _tabs() {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: Container(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _tabItem('Doctors', selected: true),
                const SizedBox(width: 32),
                _tabItem('Retailers'),
                const SizedBox(width: 32),
                _tabItem('Stockists'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tabItem(String title, {bool selected = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: selected ? AppColors.darkPurple : Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        if (selected)
          Container(
            height: 3,
            width: 60,
            decoration: BoxDecoration(
              color: AppColors.darkPurple,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }

  Widget _contactCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: const NetworkImage(
                    'https://via.placeholder.com/150',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Dr. Rajesh Sharma',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Cardiologist',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Indiranagar Clinic, Bangalore',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Last visit: Dec 1, 2023',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.darkPurple,
                borderRadius: BorderRadius.circular(4),
              ),
              padding: const EdgeInsets.all(4),
              child: const Icon(Icons.check, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactGrid({bool isPortrait = false}) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true, // ⭐ important
      physics: const NeverScrollableScrollPhysics(), // ⭐ avoid extra height
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        mainAxisExtent: isPortrait ? 140 : 130,
      ),
      itemCount: 6,
      itemBuilder: (_, __) => _contactCard(),
    );
  }

  /* Widget _contactGrid({bool isPortrait = false}) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isPortrait ? 2 : 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        mainAxisExtent: isPortrait ? 140 : 130,
      ),
      itemCount: 6,
      itemBuilder: (_, __) => _contactCard(),
    );
  }*/

  Widget _selectedContactsSection({
    required bool isPortrait,
    required BuildContext context,
  }) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Selected Contacts (5)',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkPurple,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Clear All',
                  style: TextStyle(color: AppColors.darkPurple),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: 5,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, __) => const _SelectedContactItem(),
          ),
          const SizedBox(height: 16),
          const Divider(thickness: 1, height: 1, color: Colors.grey),
          const SizedBox(height: 16),
          _contactDetailsPreview(),
          const SizedBox(height: 16),
          const Divider(thickness: 1, height: 1, color: Colors.grey),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TourSummaryTabletScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.darkPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Continue',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactDetailsPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contact Details Preview',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: const NetworkImage(
                'https://via.placeholder.com/150',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Dr. Suresh Kumar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'General Physician',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Malleshwaram General Hospital, Bangalore',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Phone: +91 98765 43210',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Email: drsureshkumar@email.com',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SelectedContactItem extends StatelessWidget {
  const _SelectedContactItem();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: const NetworkImage(
            'https://via.placeholder.com/150',
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Dr. Rajesh Sharma - Cardiologist',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
