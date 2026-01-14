import 'package:flutter/material.dart';
import '/components/color.dart';
import '../workingday/working_day_location_tablet.dart';
import '../nonworking/non_working_day_tablet.dart';
import '../leave/leave_type_tablet.dart';

class SelectDayTypeTablet extends StatefulWidget {
  const SelectDayTypeTablet({super.key});

  @override
  State<SelectDayTypeTablet> createState() => _SelectDayTypeTabletState();
}

class _SelectDayTypeTabletState extends State<SelectDayTypeTablet> {
  DateTime? selectedDate;
  bool multiDate = false;
  int selectedCard = 0;

  double _scaledFont(BuildContext context, double base) {
    final width = MediaQuery.of(context).size.width;
    final scale = (width / 1024).clamp(1.0, 1.4);
    return base * scale;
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
            'Select Day Type',
            style: TextStyle(
              color: Colors.white,
              fontSize: _scaledFont(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Step 1 of 3',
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _calendarPanel(),
                      const SizedBox(height: 8),
                      Builder(
                        builder: (context) => Text(
                          'Date rules apply based on day type selected',
                          style: TextStyle(
                            fontSize: _scaledFont(context, 14),
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(flex: 6, child: _dayTypePanel()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _calendarPanel() {
    return Container(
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
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmallScreen = constraints.maxWidth < 600;

                    return Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runSpacing: 8,
                      spacing: 12,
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

                        SizedBox(
                          width: isSmallScreen ? double.infinity : null,
                          child: Align(
                            alignment: isSmallScreen
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: TextButton(
                              onPressed: () =>
                                  setState(() => selectedDate = null),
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
                        ),
                      ],
                    );
                  },
                ),

                /* LayoutBuilder(
                  builder: (context, constraints) {
                    final screenWidth = MediaQuery.of(context).size.width;
                    final isSmallScreen = screenWidth < 600;

                    if (isSmallScreen) {
                      // Small screen: Stack vertically
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Switch(
                                value: multiDate,
                                activeColor: const Color(0xFF2C153F),
                                onChanged: (v) => setState(() => multiDate = v),
                              ),
                              const SizedBox(width: 8),
                              Builder(
                                builder: (context) => Text(
                                  'Select Multiple Dates',
                                  style: TextStyle(
                                    fontSize: _scaledFont(context, 14),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton(
                              onPressed: () =>
                                  setState(() => selectedDate = null),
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
                      );
                    } else {
                      // Large screen: Keep in same row
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Switch(
                                value: multiDate,
                                activeColor: const Color(0xFF2C153F),
                                onChanged: (v) => setState(() => multiDate = v),
                              ),
                              const SizedBox(width: 8),
                              Builder(
                                builder: (context) => Text(
                                  'Select Multiple Dates',
                                  style: TextStyle(
                                    fontSize: _scaledFont(context, 14),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () =>
                                setState(() => selectedDate = null),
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
                      );
                    }
                  },
                ),*/
              ],
            ),
          );
        },
      ),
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
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _dayTypePanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Builder(
          builder: (context) => Text(
            'Select Day Type',
            style: TextStyle(
              fontSize: _scaledFont(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _dayTypeCard(
          index: 0,
          title: 'Working Day',
          description:
              'Field work with doctor visits, retailer calls,\nand stockist meetings',
          badge: 'HQ: Multiple | Ex-HQ/OS: Single',
          icon: Icons.work_outline,
          iconBg: const Color(0xFF4A1E78),
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE6D9F7).withOpacity(0.3),
              const Color(0xFFF1E6FF).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          titleColor: const Color(0xFF4A1E78),
          badgeBackground: const Color(0xFF4A1E78),
          badgeTextColor: Colors.white,
        ),
        _dayTypeCard(
          index: 1,
          title: 'Non-Working Day',
          description:
              'Training, conference, CME, office work,\nor other non-field activities',
          badge: 'Single date only',
          icon: Icons.description_outlined,
          iconBg: const Color(0xFF1E88E5),
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE3F2FD).withOpacity(0.3),
              const Color(0xFFBBDEFB).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          titleColor: const Color(0xFF1565C0), // darker sky blue
          badgeBackground: const Color(0xFFE3F2FD),
          badgeTextColor: Colors.black87,
        ),
        _dayTypeCard(
          index: 2,
          title: 'Leave',
          description:
              'Planned leave, sick leave, casual leave,\nor other absence',
          badge: 'Multiple dates allowed',
          icon: Icons.event_available,
          iconBg: const Color(0xFFF57C00),
          gradient: LinearGradient(
            colors: [
              const Color(0xFFFFE0B2).withOpacity(0.3),
              const Color(0xFFFFCC80).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          titleColor: const Color(0xFFE65100),
          badgeBackground: const Color(0xFFFFE0B2),
          badgeTextColor: Colors.black87,
        ),
        const SizedBox(height: 12),
        _continueAction(),
      ],
    );
  }

  Widget _continueAction() {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Align(
        alignment: Alignment.centerRight,
        child: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () {
              switch (selectedCard) {
                case 0: // Working Day
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WorkingDayLocationTablet(),
                    ),
                  );
                  break;
                case 1: // Non-Working Day
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NonWorkingDayTablet(),
                    ),
                  );
                  break;
                case 2: // Leave
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LeaveTypeTablet()),
                  );
                  break;
              }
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
      ),
    );
  }

  Widget _dayTypeCard({
    required int index,
    required String title,
    required String description,
    required String badge,
    required IconData icon,
    required Color iconBg,
    required LinearGradient gradient,
    required Color titleColor,
    required Color badgeBackground,
    required Color badgeTextColor,
  }) {
    final selected = selectedCard == index;

    return GestureDetector(
      onTap: () => setState(() => selectedCard = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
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
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: iconBg,
              child: Icon(icon, color: Colors.white, size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Builder(
                          builder: (context) => Text(
                            title,
                            style: TextStyle(
                              fontSize: _scaledFont(context, 22),
                              fontWeight: FontWeight.w700,
                              color: titleColor,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: badgeBackground,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Builder(
                          builder: (context) => Text(
                            badge,
                            style: TextStyle(
                              fontSize: _scaledFont(context, 12),
                              fontWeight: FontWeight.w500,
                              color: badgeTextColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Builder(
                    builder: (context) => Text(
                      description,
                      style: TextStyle(
                        fontSize: _scaledFont(context, 16),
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
