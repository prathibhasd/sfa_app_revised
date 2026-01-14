/*import 'package:flutter/material.dart';
import '/components/color.dart';
import '../contact/select_contact_tab.dart';

class LeaveTypeTablet extends StatefulWidget {
  const LeaveTypeTablet({super.key});

  @override
  State<LeaveTypeTablet> createState() => _LeaveTypeTabletState();
}

class _LeaveTypeTabletState extends State<LeaveTypeTablet> {
  Set<int> selectedDates = {15, 16};
  bool multiDate = true;
  int selectedCard = 0;
  final ScrollController _leftPanelScrollController = ScrollController();

  // Responsive font scaling
  double _scaledFont(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    final scale = (width / 1024).clamp(1.0, 1.4);
    return baseSize * scale;
  }

  @override
  void dispose() {
    _leftPanelScrollController.dispose();
    super.dispose();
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
            'Leave',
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
            Expanded(flex: 6, child: _leaveTypePanel()),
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
              return Theme(
                data: Theme.of(context).copyWith(
                  scrollbarTheme: ScrollbarThemeData(
                    thumbColor: MaterialStateProperty.all(
                      Colors.grey.withOpacity(0.5),
                    ),
                    thickness: MaterialStateProperty.all(6),
                    radius: const Radius.circular(3),
                  ),
                ),
                child: Scrollbar(
                  controller: _leftPanelScrollController,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    controller: _leftPanelScrollController,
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
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              children: [
                                Switch(
                                  value: multiDate,
                                  activeColor: const Color(0xFF2C153F),
                                  onChanged: (v) =>
                                      setState(() => multiDate = v),
                                ),
                                Builder(
                                  builder: (context) => Text(
                                    'Select Multiple Dates',
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    style: TextStyle(
                                      fontSize: _scaledFont(context, 14),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            ConstrainedBox(
                              constraints: const BoxConstraints(minWidth: 120),
                              child: TextButton(
                                onPressed: () =>
                                    setState(() => selectedDates.clear()),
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
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Builder(
          builder: (context) => Text(
            'Multiple dates allowed for leave',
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
        final selected = selectedDates.contains(day);

        return GestureDetector(
          onTap: () {
            setState(() {
              if (selected) {
                selectedDates.remove(day);
              } else {
                if (multiDate) {
                  selectedDates.add(day);
                } else {
                  selectedDates = {day};
                }
              }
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
  Widget _leaveTypePanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Builder(
              builder: (context) => Text(
                'Select Leave Type',
                style: TextStyle(
                  fontSize: _scaledFont(context, 20),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _leaveTypeGrid(),
            const SizedBox(height: 12),
            Builder(
              builder: (context) => Text(
                'Leave types may vary by company policy',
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
        ),
      ),
    );
  }

  Widget _leaveTypeGrid() {
    final leaveTypes = [
      {
        'title': 'Planned Leave',
        'description': 'Pre-approved planned leave',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFFFE0B2).withOpacity(0.3),
            const Color(0xFFFFCC80).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.event_available,
        'iconBg': Colors.orange,
      },
      {
        'title': 'Sick Leave',
        'description': 'Medical or health-related absence',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFFFCDD2).withOpacity(0.3),
            const Color(0xFFF8BBD0).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.medical_services,
        'iconBg': Colors.red,
      },
      {
        'title': 'Casual Leave',
        'description': 'Short-term personal leave',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFFFF9C4).withOpacity(0.3),
            const Color(0xFFFFF59D).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.sentiment_satisfied,
        'iconBg': Colors.amber,
      },
      {
        'title': 'Emergency Leave',
        'description': 'Urgent or unforeseen circumstances',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFE1BEE7).withOpacity(0.3),
            const Color(0xFFCE93D8).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.warning,
        'iconBg': Colors.purple,
      },
      {
        'title': 'Vacation Leave',
        'description': 'Extended personal vacation',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFC8E6C9).withOpacity(0.3),
            const Color(0xFFA5D6A7).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.beach_access,
        'iconBg': Colors.green,
      },
      {
        'title': 'Other Leave',
        'description': 'Specify custom leave reason',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFB3E5FC).withOpacity(0.3),
            const Color(0xFF81D4FA).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.more_horiz,
        'iconBg': Colors.blue,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.2,
      ),
      itemCount: leaveTypes.length,
      itemBuilder: (context, index) {
        final leaveType = leaveTypes[index];
        return _leaveTypeCard(
          index: index,
          title: leaveType['title'] as String,
          description: leaveType['description'] as String,
          gradient: leaveType['gradient'] as LinearGradient,
          icon: leaveType['icon'] as IconData,
          iconBg: leaveType['iconBg'] as Color,
        );
      },
    );
  }

  Widget _leaveTypeCard({
    required int index,
    required String title,
    required String description,
    required LinearGradient gradient,
    required IconData icon,
    required Color iconBg,
  }) {
    final selected = selectedCard == index;

    return GestureDetector(
      onTap: () => setState(() => selectedCard = index),
      child: Container(
        padding: const EdgeInsets.all(12),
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
              height: 56,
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
                      description,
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
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Colors.black54, size: 20),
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

class LeaveTypeTablet extends StatefulWidget {
  const LeaveTypeTablet({super.key});

  @override
  State<LeaveTypeTablet> createState() => _LeaveTypeTabletState();
}

class _LeaveTypeTabletState extends State<LeaveTypeTablet> {
  Set<int> selectedDates = {15, 16};
  bool multiDate = true;
  int selectedCard = 0;
  final ScrollController _leftPanelScrollController = ScrollController();

  double _scaledFont(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    final scale = (width / 1024).clamp(1.0, 1.4);
    return baseSize * scale;
  }

  @override
  void dispose() {
    _leftPanelScrollController.dispose();
    super.dispose();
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
            'Leave',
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
            Expanded(flex: 6, child: _leaveTypePanel()),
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
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Switch(
                  value: multiDate,
                  activeColor: const Color(0xFF2C153F),
                  onChanged: (v) => setState(() => multiDate = v),
                ),
                Builder(
                  builder: (context) => Text(
                    'Select Multiple Dates',
                    softWrap: true,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      fontSize: _scaledFont(context, 14),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 120),
              child: TextButton(
                onPressed: () => setState(() => selectedDates.clear()),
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
            ),
          ],
        ),
        SizedBox(height: isLandscape ? 4 : 8),
        Builder(
          builder: (context) => Text(
            'Multiple dates allowed for leave',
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
        final selected = selectedDates.contains(day);

        return GestureDetector(
          onTap: () {
            setState(() {
              if (selected) {
                selectedDates.remove(day);
              } else {
                if (multiDate) {
                  selectedDates.add(day);
                } else {
                  selectedDates = {day};
                }
              }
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

  Widget _leaveTypePanel() {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Builder(
          builder: (context) => Text(
            'Select Leave Type',
            style: TextStyle(
              fontSize: _scaledFont(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: isLandscape ? 8 : 12),
        _leaveTypeGrid(),
        SizedBox(height: isLandscape ? 8 : 12),
        Builder(
          builder: (context) => Text(
            'Leave types may vary by company policy',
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

  Widget _leaveTypeGrid() {
    final leaveTypes = [
      {
        'title': 'Planned Leave',
        'description': 'Pre-approved planned leave',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFFFE0B2).withOpacity(0.3),
            const Color(0xFFFFCC80).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.event_available,
        'iconBg': Colors.orange,
      },
      {
        'title': 'Sick Leave',
        'description': 'Medical or health-related absence',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFFFCDD2).withOpacity(0.3),
            const Color(0xFFF8BBD0).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.medical_services,
        'iconBg': Colors.red,
      },
      {
        'title': 'Casual Leave',
        'description': 'Short-term personal leave',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFFFF9C4).withOpacity(0.3),
            const Color(0xFFFFF59D).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.sentiment_satisfied,
        'iconBg': Colors.amber,
      },
      {
        'title': 'Emergency Leave',
        'description': 'Urgent or unforeseen circumstances',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFE1BEE7).withOpacity(0.3),
            const Color(0xFFCE93D8).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.warning,
        'iconBg': Colors.purple,
      },
      {
        'title': 'Vacation Leave',
        'description': 'Extended personal vacation',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFC8E6C9).withOpacity(0.3),
            const Color(0xFFA5D6A7).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.beach_access,
        'iconBg': Colors.green,
      },
      {
        'title': 'Other Leave',
        'description': 'Specify custom leave reason',
        'gradient': LinearGradient(
          colors: [
            const Color(0xFFB3E5FC).withOpacity(0.3),
            const Color(0xFF81D4FA).withOpacity(0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.more_horiz,
        'iconBg': Colors.blue,
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isLandscape =
            MediaQuery.of(context).orientation == Orientation.landscape;

        // Determine grid columns and aspect ratio based on screen size and orientation
        int crossAxisCount;
        double childAspectRatio;

        if (isLandscape) {
          // Landscape: 2 columns, more horizontal space
          crossAxisCount = 2;
          childAspectRatio = 2.5;
        } else {
          // Portrait: Check screen width for optimal layout
          if (screenWidth < 600) {
            // Small screens: 1 column, tall cards
            crossAxisCount = 1;
            childAspectRatio = 3.5;
          } else if (screenWidth < 800) {
            // Medium screens: 1 column, slightly shorter
            crossAxisCount = 1;
            childAspectRatio = 3.2;
          } else {
            // Larger screens: 2 columns
            crossAxisCount = 2;
            childAspectRatio = 2.2;
          }
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: isLandscape ? 8 : 12,
            crossAxisSpacing: isLandscape ? 8 : 12,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: leaveTypes.length,
          itemBuilder: (context, index) {
            final leaveType = leaveTypes[index];
            return _leaveTypeCard(
              index: index,
              title: leaveType['title'] as String,
              description: leaveType['description'] as String,
              gradient: leaveType['gradient'] as LinearGradient,
              icon: leaveType['icon'] as IconData,
              iconBg: leaveType['iconBg'] as Color,
            );
          },
        );
      },
    );
  }

  Widget _leaveTypeCard({
    required int index,
    required String title,
    required String description,
    required LinearGradient gradient,
    required IconData icon,
    required Color iconBg,
  }) {
    final selected = selectedCard == index;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return GestureDetector(
      onTap: () => setState(() => selectedCard = index),
      child: Container(
        padding: EdgeInsets.all(isLandscape ? 10 : 12),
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: isLandscape ? 44 : 48,
              height: isLandscape ? 44 : 48,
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
            SizedBox(width: isLandscape ? 10 : 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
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
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Builder(
                    builder: (context) => Text(
                      description,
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
            SizedBox(width: isLandscape ? 6 : 8),
            Icon(
              Icons.chevron_right,
              color: Colors.black54,
              size: isLandscape ? 18 : 20,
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
