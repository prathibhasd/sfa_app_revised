import 'package:flutter/material.dart';
import 'dart:math' as math;
import '/components/color.dart';

class PerformanceAnalyticsScreen extends StatefulWidget {
  const PerformanceAnalyticsScreen({super.key});

  @override
  State<PerformanceAnalyticsScreen> createState() =>
      _PerformanceAnalyticsScreenState();
}

class _PerformanceAnalyticsScreenState
    extends State<PerformanceAnalyticsScreen> {
  int _selectedTabIndex = 0; // 0: Area-wise, 1: Doctor-wise

  // Helper method for responsive font sizing
  double _responsiveFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    const baseWidth = 375.0;
    double scaleFactor = screenWidth / baseWidth;
    scaleFactor = scaleFactor.clamp(0.8, 1.2); // Min 0.8x, Max 1.2x
    final fontSize = baseSize * scaleFactor;
    return fontSize.clamp(12.0, baseSize * 1.2);
  }

  // Helper method for responsive spacing
  double _responsiveSpacing(BuildContext context, double baseSpacing) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    if (isLandscape && screenHeight < 500) {
      return baseSpacing * 0.7;
    } else if (!isLandscape && MediaQuery.of(context).size.width < 360) {
      return baseSpacing * 0.85;
    }
    return baseSpacing;
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final screenHeight = MediaQuery.of(context).size.height;

    // 🔥 Increased AppBar heights to prevent overlap
    final appBarHeight = isLandscape
        ? (screenHeight * 0.15).clamp(110.0, 140.0) // Much taller in landscape
        : (screenHeight * 0.12).clamp(130.0, 160.0); // Taller in portrait

    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      appBar: _buildAppBar(context, appBarHeight),
      body: SingleChildScrollView(
        /*  padding: EdgeInsets.symmetric(
          horizontal: _responsiveSpacing(context, 16),
        ),*/
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTabSwitcher(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildOverallSummaryCard(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildComparisonAndDistributionRow(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildAreaWisePerformanceTable(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildMonthlyTrendAndTopPerformersRow(context),
            SizedBox(height: _responsiveSpacing(context, 16)),
            _buildFooterAction(context),
            SizedBox(
              height:
                  MediaQuery.of(context).padding.bottom +
                  _responsiveSpacing(context, 20),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, double height) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final screenHeight = MediaQuery.of(context).size.height;

    /// Base app bar height - increased for landscape
    final baseHeight = height + _responsiveSpacing(context, 20);

    /// 🔥 Dynamic overlap based on screen height and orientation
    final double overlapHeight = isLandscape
        ? (screenHeight * 0.12).clamp(
            70.0,
            100.0,
          ) // Smaller overlap in landscape
        : (screenHeight * 0.10).clamp(
            80.0,
            140.0,
          ); // Normal overlap in portrait

    /// Position the overlapping content - MORE space from bottom in landscape
    final bottomOffset = isLandscape
        ? -overlapHeight /
              1.5 // More gap in landscape
        : -overlapHeight / 2.8; // Normal gap in portrait

    return PreferredSize(
      preferredSize: Size.fromHeight(baseHeight + (overlapHeight * 0.35)),
      //preferredSize: Size.fromHeight(baseHeight + overlapHeight * 0.2),
      //preferredSize: Size.fromHeight(baseHeight + overlapHeight),
      child: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        flexibleSpace: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: baseHeight,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.darkPurple, AppColors.darkPurple],
                ),
              ),
            ),

            /// Title row
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              left: _responsiveSpacing(context, 8),
              right: _responsiveSpacing(context, 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Text(
                      'Performance Analytics',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: _responsiveFontSize(context, 18),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            /* SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  _responsiveSpacing(context, 16),
                  _responsiveSpacing(context, 20),
                  _responsiveSpacing(context, 16),
                  0,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        'Performance Analytics',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: _responsiveFontSize(context, 18),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.share, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),*/

            /// Overlapping content
            Positioned(
              bottom: bottomOffset,
              left: _responsiveSpacing(context, 16),
              right: _responsiveSpacing(context, 16),
              child: _buildProfileAndFilterRow(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileAndFilterRow(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Row(
      children: [
        Expanded(
          flex: isLandscape ? 3 : 2,
          child: Container(
            padding: EdgeInsets.all(_responsiveSpacing(context, 12)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: _responsiveFontSize(context, 22),
                  backgroundColor: AppColors.darkPurple.withOpacity(0.1),
                  child: Icon(
                    Icons.person,
                    size: _responsiveFontSize(context, 22),
                    color: AppColors.darkPurple,
                  ),
                ),
                SizedBox(width: _responsiveSpacing(context, 12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Rajesh Kumar',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 14),
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: _responsiveSpacing(context, 4)),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Territory: ',
                              style: TextStyle(
                                fontSize: _responsiveFontSize(context, 14),
                                fontWeight: FontWeight.w400,
                                color: Colors.black87,
                              ),
                            ),
                            TextSpan(
                              text: 'Karnataka South',
                              style: TextStyle(
                                fontSize: _responsiveFontSize(context, 14),
                                fontWeight: FontWeight.w400,
                                color: Colors.black87,
                              ),
                            ),
                          ],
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
        ),
        SizedBox(width: _responsiveSpacing(context, 12)),
        Flexible(
          flex: isLandscape ? 2 : 1,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: _responsiveSpacing(context, 10),
              vertical: _responsiveSpacing(context, 10),
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    'Last 3 Months (Sep–Nov 2024)',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(
                        context,
                        isLandscape ? 12 : 14,
                      ),
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: _responsiveSpacing(context, 6)),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: _responsiveFontSize(context, 18),
                  color: Colors.black87,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabSwitcher(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(child: _buildTab(context, 'Area-wise', 0)),
          Expanded(child: _buildTab(context, 'Doctor-wise', 1)),
        ],
      ),
    );
  }

  Widget _buildTab(BuildContext context, String label, int index) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: _responsiveSpacing(context, 14),
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? const Color(0xFF5A2D8A) : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: _responsiveFontSize(context, 14),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected
                ? const Color(0xFF5A2D8A)
                : const Color(0xFF9E9E9E),
          ),
        ),
      ),
    );
  }

  Widget _buildOverallSummaryCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overall Summary',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          Divider(color: Colors.grey.shade300),
          SizedBox(height: _responsiveSpacing(context, 12)),
          LayoutBuilder(
            builder: (context, constraints) {
              // Always use Row layout with Flexible widgets to prevent overflow
              // Avg Contacts will appear on the right side on all screen sizes
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Total Tours section - takes more space
                  Expanded(
                    flex: 7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Tours',
                          style: TextStyle(
                            fontSize: _responsiveFontSize(context, 14),
                            fontWeight: FontWeight.w400,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: _responsiveSpacing(context, 4)),
                        Text(
                          '36',
                          style: TextStyle(
                            fontSize: _responsiveFontSize(context, 24),
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: _responsiveSpacing(context, 8)),
                        // Completed/Cancelled badges - responsive layout
                        LayoutBuilder(
                          builder: (context, badgeConstraints) {
                            final availableWidth = badgeConstraints.maxWidth;
                            final isNarrow = availableWidth < 250;

                            if (isNarrow) {
                              // Stack vertically on narrow screens
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: _responsiveSpacing(
                                        context,
                                        8,
                                      ),
                                      vertical: _responsiveSpacing(context, 4),
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'Completed: 34 (94%)',
                                      style: TextStyle(
                                        fontSize: _responsiveFontSize(
                                          context,
                                          12,
                                        ),
                                        fontWeight: FontWeight.w500,
                                        color: Colors.green.shade700,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: _responsiveSpacing(context, 8),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: _responsiveSpacing(
                                        context,
                                        8,
                                      ),
                                      vertical: _responsiveSpacing(context, 4),
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade50,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'Cancelled: 2 (6%)',
                                      style: TextStyle(
                                        fontSize: _responsiveFontSize(
                                          context,
                                          12,
                                        ),
                                        fontWeight: FontWeight.w500,
                                        color: Colors.red.shade700,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else {
                              // Horizontal layout on wider screens
                              return Row(
                                children: [
                                  Flexible(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: _responsiveSpacing(
                                          context,
                                          8,
                                        ),
                                        vertical: _responsiveSpacing(
                                          context,
                                          4,
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.green.shade50,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'Completed: 34 (94%)',
                                        style: TextStyle(
                                          fontSize: _responsiveFontSize(
                                            context,
                                            12,
                                          ),
                                          fontWeight: FontWeight.w500,
                                          color: Colors.green.shade700,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: _responsiveSpacing(context, 8),
                                  ),
                                  Flexible(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: _responsiveSpacing(
                                          context,
                                          8,
                                        ),
                                        vertical: _responsiveSpacing(
                                          context,
                                          4,
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.red.shade50,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'Cancelled: 2 (6%)',
                                        style: TextStyle(
                                          fontSize: _responsiveFontSize(
                                            context,
                                            12,
                                          ),
                                          fontWeight: FontWeight.w500,
                                          color: Colors.red.shade700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: _responsiveSpacing(context, 12)),
                  // Avg Contacts section - always on the right
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Avg Contacts',
                          style: TextStyle(
                            fontSize: _responsiveFontSize(context, 14),
                            fontWeight: FontWeight.w400,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: _responsiveSpacing(context, 4)),
                        Text(
                          '7.2',
                          style: TextStyle(
                            fontSize: _responsiveFontSize(context, 24),
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          Divider(color: Colors.grey.shade300),
          SizedBox(height: _responsiveSpacing(context, 12)),
          Text(
            'Total Contacts Met: 245',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonAndDistributionRow(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isMobile = screenWidth < 600;

        if (isMobile) {
          // Stack vertically on mobile - Contact Type Distribution below Area Performance
          return Column(
            children: [
              _buildAreaPerformanceComparisonCard(context),
              SizedBox(height: _responsiveSpacing(context, 12)),
              _buildContactTypeDistributionCard(context),
            ],
          );
        } else {
          // Horizontal layout on tablet/wide screens
          return Row(
            children: [
              Expanded(child: _buildAreaPerformanceComparisonCard(context)),
              SizedBox(width: _responsiveSpacing(context, 12)),
              Expanded(child: _buildContactTypeDistributionCard(context)),
            ],
          );
        }
      },
    );
  }

  Widget _buildAreaPerformanceComparisonCard(BuildContext context) {
    final areas = [
      {
        'name': 'HQ Bangalore',
        'tours': 24,
        'percentage': 67,
        'color': const Color(0xFF6A3DB8),
      },
      {
        'name': 'Ex HQ Tumkur',
        'tours': 8,
        'percentage': 22,
        'color': Colors.blue,
      },
      {
        'name': 'Ex HQ Sira',
        'tours': 2,
        'percentage': 6,
        'color': Colors.lightBlue,
      },
      {
        'name': 'OS Mysore',
        'tours': 2,
        'percentage': 6,
        'color': Colors.orange,
      },
    ];

    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Area Performance Comparison',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          ...List.generate(areas.length, (index) {
            final area = areas[index];
            final areaName = area['name'] as String;
            final tours = area['tours'] as int;
            final percentage = area['percentage'] as int;
            final color = area['color'] as Color;
            final progressValue = percentage / 100;
            final isLongBar =
                percentage > 30; // Show percentage inside if bar is long enough

            return Padding(
              padding: EdgeInsets.only(bottom: _responsiveSpacing(context, 12)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Area name - first column
                  Expanded(
                    flex: 2,
                    child: Text(
                      areaName,
                      style: TextStyle(
                        fontSize: _responsiveFontSize(context, 13),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  SizedBox(width: _responsiveSpacing(context, 8)),
                  // Progress bar - second column (only colored portion, no grey background)
                  Expanded(
                    flex: 3,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final maxWidth = constraints.maxWidth;
                        final barWidth = maxWidth * progressValue;
                        final barHeight = _responsiveFontSize(context, 20);

                        return isLongBar
                            ? SizedBox(
                                height: barHeight,
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    // Colored progress bar (no grey background)
                                    Container(
                                      width: barWidth,
                                      height: barHeight,
                                      decoration: BoxDecoration(
                                        color: color,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    // Percentage inside progress bar - centered
                                    if (barWidth >
                                        40) // Only show if bar is wide enough
                                      Positioned(
                                        left: 0,
                                        width: barWidth,
                                        child: Center(
                                          child: Text(
                                            '$percentage%',
                                            style: TextStyle(
                                              fontSize: _responsiveFontSize(
                                                context,
                                                11,
                                              ),
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              shadows: [
                                                Shadow(
                                                  color: Colors.black
                                                      .withOpacity(0.3),
                                                  blurRadius: 2,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              )
                            : Row(
                                children: [
                                  // Colored progress bar (no grey background)
                                  Container(
                                    width: barWidth,
                                    height: barHeight,
                                    decoration: BoxDecoration(
                                      color: color,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  SizedBox(
                                    width: _responsiveSpacing(context, 8),
                                  ),
                                  // Percentage in front of small progress bar
                                  Text(
                                    '$percentage%',
                                    style: TextStyle(
                                      fontSize: _responsiveFontSize(
                                        context,
                                        13,
                                      ),
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              );
                      },
                    ),
                  ),
                  SizedBox(width: _responsiveSpacing(context, 8)),
                  // Tours count - right side (third column)
                  Text(
                    '$tours tours',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 13),
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildContactTypeDistributionCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Contact Type Distribution',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          Center(
            child: SizedBox(
              height: _responsiveFontSize(context, 150),
              width: _responsiveFontSize(context, 150),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: Size(
                      _responsiveFontSize(context, 150),
                      _responsiveFontSize(context, 150),
                    ),
                    painter: _DonutChartPainter(
                      doctors: 0.65,
                      retailers: 0.25,
                      stockists: 0.10,
                      context: context,
                      responsiveFontSize: _responsiveFontSize,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Total',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 12),
                          fontWeight: FontWeight.w400,
                          color: Colors.black54,
                        ),
                      ),
                      Text(
                        '245',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 20),
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          Column(
            children: [
              _buildCenteredLegendItem(
                context,
                'Doctors',
                65,
                160,
                const Color(0xFF6A3DB8),
              ),
              SizedBox(height: _responsiveSpacing(context, 6)),
              _buildCenteredLegendItem(
                context,
                'Retailers',
                25,
                61,
                Colors.green,
              ),
              SizedBox(height: _responsiveSpacing(context, 6)),
              _buildCenteredLegendItem(
                context,
                'Stockists',
                10,
                24,
                Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCenteredLegendItem(
    BuildContext context,
    String label,
    int percentage,
    int count,
    Color color,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: _responsiveFontSize(context, 12),
          height: _responsiveFontSize(context, 12),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: _responsiveSpacing(context, 8)),
        Text(
          '$label: $percentage% ($count contacts)',
          style: TextStyle(
            fontSize: _responsiveFontSize(context, 12),
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildAreaWisePerformanceTable(BuildContext context) {
    final tableData = [
      {
        'area': 'HQ Bangalore',
        'tours': 24,
        'contacts': 168,
        'success': 96,
        'total': 168,
        'contactsMet': 168,
        'color': const Color(0xFF6A3DB8),
      },
      {
        'area': 'Ex HQ Tumkur',
        'tours': 8,
        'contacts': 56,
        'success': 90,
        'total': 56,
        'contactsMet': 56,
        'color': Colors.blue,
      },
      {
        'area': 'Ex HQ Sira',
        'tours': 2,
        'contacts': 12,
        'success': 100,
        'total': 12,
        'contactsMet': 12,
        'color': Colors.green,
      },
      {
        'area': 'OS Mysore',
        'tours': 2,
        'contacts': 9,
        'success': 88,
        'total': 9,
        'contactsMet': 9,
        'color': Colors.orange,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Area-wise Performance',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),

          /// 🔥 Horizontal scroll wrapper
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 900, // important: allows scrolling on small screens
              child: Column(
                children: [
                  /// HEADER ROW
                  _tableHeader(),

                  const Divider(),

                  /// DATA ROWS
                  ...tableData.asMap().entries.map((entry) {
                    final index = entry.key;
                    final data = entry.value;
                    return _tableRow(
                      data,
                      isLast: index == tableData.length - 1,
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableHeader() {
    return Row(
      children: const [
        _HeaderCell('Area', width: 160),
        _HeaderCell('Tours'),
        _HeaderCell('Contacts'),
        _HeaderCell('Success'),
        _HeaderCell('Contacts'),
        _HeaderCell('Total'),
        _HeaderCell('Total Contacts Met', width: 160),
      ],
    );
  }

  Widget _tableRow(Map<String, dynamic> data, {bool isLast = false}) {
    final successColor = _getSuccessColor(data['success']);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              _DataCell(data['area'], width: 160),
              _DataCell('${data['tours']}'),
              _DataCell('${data['contacts']}'),
              _SuccessCell('${data['success']}%', successColor),
              _DataCell('${data['contacts']}'),
              _DataCell('${data['total']}'),
              _ProgressCell(
                value: data['contactsMet'] / data['total'],
                label: '${data['contactsMet']}',
                color: data['color'],
              ),
            ],
          ),
        ),
        // Thin grey divider below each row (except last)
        if (!isLast)
          Divider(color: Colors.grey.shade300, thickness: 1, height: 1),
      ],
    );
  }

  Color _getSuccessColor(int percentage) {
    if (percentage >= 95) {
      return Colors.green;
    } else if (percentage >= 90) {
      return Colors.blue;
    } else {
      return Colors.orange;
    }
  }

  Widget _buildMonthlyTrendAndTopPerformersRow(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildMonthlyToursTrendCard(context)),
        SizedBox(width: _responsiveSpacing(context, 12)),
        Expanded(child: _buildTopPerformersCard(context)),
      ],
    );
  }

  Widget _buildMonthlyToursTrendCard(BuildContext context) {
    final months = ['Sep', 'Oct', 'Nov'];
    final values = [12, 11, 13];

    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Monthly Tours Trend',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          SizedBox(
            height: _responsiveFontSize(context, 120),
            child: CustomPaint(
              size: Size.infinite,
              painter: _LineChartPainter(
                values: values,
                months: months,
                context: context,
                responsiveFontSize: _responsiveFontSize,
                responsiveSpacing: _responsiveSpacing,
              ),
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 8)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.trending_up,
                color: Colors.green,
                size: _responsiveFontSize(context, 16),
              ),
              SizedBox(width: _responsiveSpacing(context, 4)),
              Text(
                'Positive trend',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 12),
                  fontWeight: FontWeight.w400,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopPerformersCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Performers',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          _buildPerformerItem(
            context,
            icon: Icons.emoji_events,
            iconColor: Colors.amber,
            title: 'Best Coverage',
            value: 'HQ Bangalore',
            subtitle: '168 contacts',
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          _buildPerformerItem(
            context,
            icon: Icons.gps_fixed,
            iconColor: Colors.red,
            title: 'Highest Success',
            value: 'Ex HQ Sira',
            subtitle: '100%',
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          _buildPerformerItem(
            context,
            icon: Icons.trending_up,
            iconColor: Colors.green,
            title: 'Most Improved',
            value: 'Ex HQ Tumkur',
            subtitle: '+15%',
          ),
        ],
      ),
    );
  }

  Widget _buildPerformerItem(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(_responsiveSpacing(context, 8)),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: _responsiveFontSize(context, 20),
          ),
        ),
        SizedBox(width: _responsiveSpacing(context, 12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: _responsiveSpacing(context, 2)),
              Text(
                value,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 14),
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 12),
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooterAction(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          setState(() {
            _selectedTabIndex = 1 - _selectedTabIndex;
          });
        },
        child: Text(
          'Switch to ${_selectedTabIndex == 0 ? 'Doctor' : 'Area'}-wise View',
          style: TextStyle(
            fontSize: _responsiveFontSize(context, 14),
            fontWeight: FontWeight.w600,
            color: const Color(0xFF5A2D8A),
          ),
        ),
      ),
    );
  }
}

// Custom Painter for Donut Chart
class _DonutChartPainter extends CustomPainter {
  final double doctors;
  final double retailers;
  final double stockists;
  final BuildContext context;
  final Function(BuildContext, double) responsiveFontSize;

  _DonutChartPainter({
    required this.doctors,
    required this.retailers,
    required this.stockists,
    required this.context,
    required this.responsiveFontSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;
    final innerRadius = radius * 0.6;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius - innerRadius;

    double startAngle = -math.pi / 2;

    // Doctors segment (Purple)
    paint.color = const Color(0xFF6A3DB8);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      doctors * 2 * math.pi,
      false,
      paint,
    );
    startAngle += doctors * 2 * math.pi;

    // Retailers segment (Green)
    paint.color = Colors.green;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      retailers * 2 * math.pi,
      false,
      paint,
    );
    startAngle += retailers * 2 * math.pi;

    // Stockists segment (Orange)
    paint.color = Colors.orange;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      stockists * 2 * math.pi,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Painter for Line Chart
class _LineChartPainter extends CustomPainter {
  final List<int> values;
  final List<String> months;
  final BuildContext context;
  final Function(BuildContext, double) responsiveFontSize;
  final Function(BuildContext, double) responsiveSpacing;

  _LineChartPainter({
    required this.values,
    required this.months,
    required this.context,
    required this.responsiveFontSize,
    required this.responsiveSpacing,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final maxValue = values.reduce(math.max);
    final minValue = values.reduce(math.min);
    final range = maxValue - minValue;
    final padding = responsiveSpacing(context, 20);
    final chartHeight = size.height - padding * 2;
    final chartWidth = size.width - padding * 2;

    final paint = Paint()
      ..color = const Color(0xFF5A2D8A)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final pointPaint = Paint()
      ..color = const Color(0xFF5A2D8A)
      ..style = PaintingStyle.fill;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    // Draw line
    final path = Path();
    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = padding + (chartWidth / (values.length - 1)) * i;
      final normalizedValue = (values[i] - minValue) / (range > 0 ? range : 1);
      final y = size.height - padding - (normalizedValue * chartHeight);
      points.add(Offset(x, y));

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);

    // Draw points and labels
    for (int i = 0; i < points.length; i++) {
      // Draw point
      canvas.drawCircle(points[i], 5, pointPaint);

      // Draw value above point
      textPainter.text = TextSpan(
        text: '${values[i]}',
        style: TextStyle(
          color: Colors.black87,
          fontSize: responsiveFontSize(context, 12),
          fontWeight: FontWeight.w600,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          points[i].dx - textPainter.width / 2,
          points[i].dy - textPainter.height - 8,
        ),
      );

      // Draw month label below
      textPainter.text = TextSpan(
        text: months[i],
        style: TextStyle(
          color: Colors.black54,
          fontSize: responsiveFontSize(context, 11),
          fontWeight: FontWeight.w400,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(points[i].dx - textPainter.width / 2, size.height - padding + 4),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HeaderCell extends StatelessWidget {
  final String text;
  final double width;

  const _HeaderCell(this.text, {this.width = 90});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _DataCell extends StatelessWidget {
  final String text;
  final double width;

  const _DataCell(this.text, {this.width = 90});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Text(text, textAlign: TextAlign.center),
    );
  }
}

class _SuccessCell extends StatelessWidget {
  final String text;
  final Color color;

  const _SuccessCell(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(color: color, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _ProgressCell extends StatelessWidget {
  final double value;
  final String label;
  final Color color;

  const _ProgressCell({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: color)),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: value,
            color: color,
            backgroundColor: Colors.grey.shade200,
            minHeight: 6,
          ),
        ],
      ),
    );
  }
}
