/*import 'package:flutter/material.dart';
import '/components/color.dart';
import '../contact/select_contact_tab.dart';

class NonWorkingDayTablet extends StatefulWidget {
  const NonWorkingDayTablet({super.key});

  @override
  State<NonWorkingDayTablet> createState() => _NonWorkingDayTabletState();
}

class _NonWorkingDayTabletState extends State<NonWorkingDayTablet> {
  DateTime? selectedDate;
  bool multiDate = false; // OFF by default
  int selectedDurationCard = 0;
  int selectedActivityCard = 0;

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
            'Non-Working Day',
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
                Expanded(flex: 6, child: _durationActivityPanel()),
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
                        Row(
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
                            const SizedBox(width: 8),
                            Switch(
                              value: multiDate,
                              activeColor: const Color(0xFF2C153F),
                              onChanged: (v) => setState(() => multiDate = v),
                            ),
                          ],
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
            'Single date only for non-working days',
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

  Widget _durationActivityPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Builder(
          builder: (context) => Text(
            'Select Duration & Activity',
            style: TextStyle(
              fontSize: _scaledFont(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Builder(
          builder: (context) => Text(
            'Duration Section',
            style: TextStyle(
              fontSize: _scaledFont(context, 14),
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _durationCard(
          index: 0,
          title: 'Full Day',
          subtitle: 'Entire day dedicated to non-working activity',
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE3F2FD).withOpacity(0.3),
              const Color(0xFFBBDEFB).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          icon: Icons.wb_sunny,
          iconBg: const Color(0xFF1E88E5),
        ),
        const SizedBox(height: 12),
        _durationCard(
          index: 1,
          title: 'Half Day',
          subtitle:
              'Split between working and non-working (select split in next step)',
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE6D9F7).withOpacity(0.3),
              const Color(0xFFF1E6FF).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          icon: Icons.brightness_6,
          iconBg: const Color(0xFF4A1E78),
        ),
        const SizedBox(height: 24),
        Builder(
          builder: (context) => Text(
            'Activity Section',
            style: TextStyle(
              fontSize: _scaledFont(context, 14),
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Builder(
          builder: (context) => Text(
            'Select Activity Type',
            style: TextStyle(
              fontSize: _scaledFont(context, 18),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _activityCardContainer(),
        const SizedBox(height: 12),
        Builder(
          builder: (context) => Text(
            'Activity list may vary by company',
            style: TextStyle(
              fontSize: _scaledFont(context, 14),
              color: Colors.black54,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _continueAction(),
      ],
    );
  }

  Widget _durationCard({
    required int index,
    required String title,
    required String subtitle,
    required LinearGradient gradient,
    required IconData icon,
    required Color iconBg,
  }) {
    final selected = selectedDurationCard == index;

    return GestureDetector(
      onTap: () => setState(() => selectedDurationCard = index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF2C153F) : Colors.transparent,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Builder(
                    builder: (context) => Text(
                      title,
                      style: TextStyle(
                        fontSize: _scaledFont(context, 18),
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Builder(
                    builder: (context) => Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: _scaledFont(context, 14),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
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

  Widget _activityCardContainer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = MediaQuery.of(context).size.width;
          final screenHeight = MediaQuery.of(context).size.height;
          // Calculate responsive crossAxisCount: 2 for most screens, 1 for very small
          final crossAxisCount = screenWidth < 500 ? 1 : 2;
          // Set max height based on screen size to enable scrolling
          final maxHeight = screenHeight * 0.4; // 40% of screen height

          return SizedBox(
            height: maxHeight.clamp(200.0, 400.0),
            child: _activityGrid(crossAxisCount: crossAxisCount),
          );
        },
      ),
    );
  }

  Widget _activityGrid({required int crossAxisCount}) {
    final activities = [
      {
        'title': 'Training',
        'subtitle': 'Company training',
        'icon': Icons.school,
      },
      {
        'title': 'Conference',
        'subtitle': 'Medical conference',
        'icon': Icons.business_center,
      },
      {
        'title': 'CME',
        'subtitle': 'Medical education',
        'icon': Icons.medical_services,
      },
      {
        'title': 'Office Work',
        'subtitle': 'Administrative',
        'icon': Icons.computer,
      },
    ];

    return GridView.builder(
      shrinkWrap: false,
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: crossAxisCount == 1 ? 2.5 : 1.4,
      ),
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final activity = activities[index];
        return _activityCard(
          index: index,
          title: activity['title'] as String,
          subtitle: activity['subtitle'] as String,
          icon: activity['icon'] as IconData,
        );
      },
    );
  }

  Widget _activityCard({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final selected = selectedActivityCard == index;

    return GestureDetector(
      onTap: () => setState(() => selectedActivityCard = index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF2C153F) : Colors.grey.shade300,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,

          // mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF1E88E5).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: const Color(0xFF1E88E5), size: 22),
            ),
            const SizedBox(height: 12),
            Builder(
              builder: (context) => Text(
                title,
                style: TextStyle(
                  fontSize: _scaledFont(context, 16),
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Builder(
              builder: (context) => Text(
                subtitle,
                style: TextStyle(
                  fontSize: _scaledFont(context, 14),
                  fontWeight: FontWeight.w400,
                  color: Colors.black54,
                ),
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
}*/
import 'package:flutter/material.dart';
import '/components/color.dart';
import '../contact/select_contact_tab.dart';

class NonWorkingDayTablet extends StatefulWidget {
  const NonWorkingDayTablet({super.key});

  @override
  State<NonWorkingDayTablet> createState() => _NonWorkingDayTabletState();
}

class _NonWorkingDayTabletState extends State<NonWorkingDayTablet> {
  DateTime? selectedDate;
  bool multiDate = false;
  int selectedDurationCard = 0;
  int selectedActivityCard = 0;

  double _scaledFont(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    final scale = (width / 1024).clamp(1.0, 1.4);
    return baseSize * scale;
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F2F7),
      appBar: AppBar(
        backgroundColor: AppColors.darkPurple,
        elevation: 0,
        toolbarHeight: isLandscape ? 60 : 72,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: false,
        titleSpacing: 0,
        title: Builder(
          builder: (context) => Text(
            'Non-Working Day',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Row(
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
            Expanded(flex: 6, child: _durationActivityPanel()),
          ],
        ),
      ),
    );
  }

  Widget _calendarPanel() {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Column(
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
        SizedBox(height: isLandscape ? 8 : 12),
        _monthHeader(),
        SizedBox(height: isLandscape ? 8 : 12),
        _calendarGrid(),
        Divider(height: isLandscape ? 24 : 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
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
                const SizedBox(width: 8),
                Switch(
                  value: multiDate,
                  activeColor: const Color(0xFF2C153F),
                  onChanged: (v) => setState(() => multiDate = v),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: isLandscape ? 4 : 8),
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
        SizedBox(height: isLandscape ? 4 : 8),
        Builder(
          builder: (context) => Text(
            'Single date only for non-working days',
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

  Widget _durationActivityPanel() {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Builder(
          builder: (context) => Text(
            'Select Duration & Activity',
            style: TextStyle(
              fontSize: _scaledFont(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: isLandscape ? 8 : 16),
        Builder(
          builder: (context) => Text(
            'Duration Section',
            style: TextStyle(
              fontSize: _scaledFont(context, 14),
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: isLandscape ? 8 : 12),
        _durationCard(
          index: 0,
          title: 'Full Day',
          subtitle: 'Entire day dedicated to non-working activity',
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE3F2FD).withOpacity(0.3),
              const Color(0xFFBBDEFB).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          icon: Icons.wb_sunny,
          iconBg: const Color(0xFF1E88E5),
        ),
        SizedBox(height: isLandscape ? 8 : 12),
        _durationCard(
          index: 1,
          title: 'Half Day',
          subtitle:
              'Split between working and non-working (select split in next step)',
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE6D9F7).withOpacity(0.3),
              const Color(0xFFF1E6FF).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          icon: Icons.brightness_6,
          iconBg: const Color(0xFF4A1E78),
        ),
        SizedBox(height: isLandscape ? 12 : 24),
        Builder(
          builder: (context) => Text(
            'Activity Section',
            style: TextStyle(
              fontSize: _scaledFont(context, 14),
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: isLandscape ? 4 : 8),
        Builder(
          builder: (context) => Text(
            'Select Activity Type',
            style: TextStyle(
              fontSize: _scaledFont(context, 18),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: isLandscape ? 8 : 12),
        _activityCardContainer(),
        SizedBox(height: isLandscape ? 8 : 12),
        Builder(
          builder: (context) => Text(
            'Activity list may vary by company',
            style: TextStyle(
              fontSize: _scaledFont(context, 14),
              color: Colors.black54,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        SizedBox(height: isLandscape ? 8 : 12),
        _continueAction(),
      ],
    );
  }

  Widget _durationCard({
    required int index,
    required String title,
    required String subtitle,
    required LinearGradient gradient,
    required IconData icon,
    required Color iconBg,
  }) {
    final selected = selectedDurationCard == index;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return GestureDetector(
      onTap: () => setState(() => selectedDurationCard = index),
      child: Container(
        padding: EdgeInsets.all(isLandscape ? 12 : 16),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF2C153F) : Colors.transparent,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: isLandscape ? 40 : 48,
              height: isLandscape ? 40 : 48,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: isLandscape ? 20 : 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Builder(
                    builder: (context) => Text(
                      title,
                      style: TextStyle(
                        fontSize: _scaledFont(context, isLandscape ? 16 : 18),
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Builder(
                    builder: (context) => Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: _scaledFont(context, isLandscape ? 12 : 14),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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

  Widget _activityCardContainer() {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = MediaQuery.of(context).size.width;
          final screenHeight = MediaQuery.of(context).size.height;
          final crossAxisCount = screenWidth < 500 ? 1 : 2;

          // Adjust height based on orientation
          final maxHeight = isLandscape
              ? screenHeight *
                    0.3 // 30% for landscape
              : screenHeight * 0.4; // 40% for portrait

          return SizedBox(
            height: maxHeight.clamp(150.0, 350.0),
            child: _activityGrid(crossAxisCount: crossAxisCount),
          );
        },
      ),
    );
  }

  Widget _activityGrid({required int crossAxisCount}) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final activities = [
      {
        'title': 'Training',
        'subtitle': 'Company training',
        'icon': Icons.school,
      },
      {
        'title': 'Conference',
        'subtitle': 'Medical conference',
        'icon': Icons.business_center,
      },
      {
        'title': 'CME',
        'subtitle': 'Medical education',
        'icon': Icons.medical_services,
      },
      {
        'title': 'Office Work',
        'subtitle': 'Administrative',
        'icon': Icons.computer,
      },
    ];

    return GridView.builder(
      shrinkWrap: false,
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: isLandscape ? 8 : 12,
        crossAxisSpacing: isLandscape ? 8 : 12,
        childAspectRatio: crossAxisCount == 1 ? 2.5 : (isLandscape ? 1.8 : 1.4),
      ),
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final activity = activities[index];
        return _activityCard(
          index: index,
          title: activity['title'] as String,
          subtitle: activity['subtitle'] as String,
          icon: activity['icon'] as IconData,
        );
      },
    );
  }

  Widget _activityCard({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final selected = selectedActivityCard == index;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return GestureDetector(
      onTap: () => setState(() => selectedActivityCard = index),
      child: Container(
        padding: EdgeInsets.all(isLandscape ? 12 : 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF2C153F) : Colors.grey.shade300,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isLandscape ? 36 : 40,
              height: isLandscape ? 36 : 40,
              decoration: BoxDecoration(
                color: const Color(0xFF1E88E5).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF1E88E5),
                size: isLandscape ? 18 : 22,
              ),
            ),
            SizedBox(height: isLandscape ? 8 : 12),
            Builder(
              builder: (context) => Text(
                title,
                style: TextStyle(
                  fontSize: _scaledFont(context, isLandscape ? 14 : 16),
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Builder(
              builder: (context) => Text(
                subtitle,
                style: TextStyle(
                  fontSize: _scaledFont(context, isLandscape ? 12 : 14),
                  fontWeight: FontWeight.w400,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _continueAction() {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Align(
      alignment: Alignment.centerRight,
      child: Builder(
        builder: (context) => ElevatedButton(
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
            padding: EdgeInsets.symmetric(
              horizontal: isLandscape ? 28 : 36,
              vertical: isLandscape ? 12 : 16,
            ),
          ),
          child: Text(
            'Continue',
            style: TextStyle(
              fontSize: _scaledFont(context, isLandscape ? 16 : 18),
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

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
