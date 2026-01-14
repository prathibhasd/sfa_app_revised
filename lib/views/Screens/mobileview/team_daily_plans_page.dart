import 'package:flutter/material.dart';
import '/components/color.dart';
import '/components/app_text_styles.dart';

class TeamDailyPlansPage extends StatelessWidget {
  const TeamDailyPlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // 🔹 HEADER (purple + hanging date selector)
          _buildHeaderSection(context),
          //const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft, // ✅ forces left
              child: Text(
                'FILTER TABS',
                textAlign: TextAlign.left,
                style: AppTextStyles.filterTabs,
              ),
              /* Text(
                'FILTER TABS',
                textAlign: TextAlign.left,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color.fromARGB(255, 28, 27, 27)),
              ),*/
            ),
          ),

          // 🔹 FILTER TABS (below header)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            // padding: const EdgeInsets.symmetric(horizontal: 16),
            // padding: const EdgeInsets.fromLTRB(16, 36, 16, 8), // ✅ space for hanging card
            child: _filterTabs(),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft, // ✅ forces left
              child: Text(
                'EMPLOYEE CARDS LIST',
                textAlign: TextAlign.left,
                style: AppTextStyles.employeecard,
              ),
              /* Text(
                'EMPLOYEE CARDS LIST',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 28, 27, 27),
                ),
              ),*/
            ),
          ),
          // 🔹 LIST CONTENT
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                const SizedBox(height: 8),
                _employeeCardFollowing(),
                const SizedBox(height: 12),
                _employeeCardDeviated(),
                const SizedBox(height: 12),
                _employeeCardFollowingFull(),
                const SizedBox(height: 12),
                _employeeCardNotStarted(),
              ],
            ),
          ),

          // 🔹 BOTTOM STATS BAR
          _bottomStats(),
        ],
      ),
    );
  }

  // ───────── HEADER ─────────
  Widget _buildHeaderSection(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: 230, // ✅ slightly reduced overall height
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 🔹 Purple header
          Container(
            height: 150, // ✅ slightly reduced header height
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              16,
              topPadding - 10, // ✅ moved header content a bit higher
              16,
              10,
            ),
            // padding: EdgeInsets.fromLTRB(16, topPadding + 12, 16, 20),
            decoration: const BoxDecoration(color: AppColors.darkPurple),
            child: Transform.translate(
              offset: const Offset(0, -30), // negative y value moves content up
              child: Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Team Daily Plans',
                    style: AppTextStyles.pageTitleWhite,
                  ),

                  /*Text(
                    'Team Daily Plans',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),*/
                  const Spacer(),
                  const Icon(Icons.filter_alt_outlined, color: Colors.white),
                  const SizedBox(width: 12),
                  const CircleAvatar(
                    radius: 16,
                    backgroundImage: AssetImage('assets/images/human.jpg'),
                  ),
                ],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft, // ✅ forces left
              child: Text(
                'DATE SELECTOR',
                textAlign: TextAlign.left,
                style: AppTextStyles.sectionTitleLight,
              ),

              /*Text(
                'DATE SELECTOR',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 237, 234, 234),
                ),
              ),*/
            ),
          ),
          // 🔹 Hanging Date Selector
          Positioned(
            bottom: 25, // ✅ makes it "hang"
            left: 16,
            right: 16,
            child: _dateSelector(),
          ),
        ],
      ),
    );
  }

  // ───────── DATE SELECTOR ─────────
  Widget _dateSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Icon(Icons.chevron_left),
          Column(
            children: [
              Text('Dec 20, 2025', style: AppTextStyles.dateValue),
              /* Text(
                'Dec 20, 2025',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),*/
              SizedBox(height: 2),
              Text('Friday', style: AppTextStyles.secondaryText),

              //Text('Friday', style: TextStyle(color: Colors.grey)),
            ],
          ),
          Icon(Icons.chevron_right),
        ],
      ),
    );
  }

  // ───────── FILTER TABS ─────────
  Widget _filterTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.zero,
      child: Row(
        children: const [
          _FilterChip('All (12)', selected: true),
          SizedBox(width: 6),
          _FilterChip('On Plan (8)'),
          SizedBox(width: 6),
          _FilterChip('Deviated (4)', color: Colors.orange),
          SizedBox(width: 6),
          _FilterChip('Pending (2)', color: Colors.amber),
        ],
      ),
    );
  }

  // ───────── EMPLOYEE CARDS ─────────
  Widget _employeeCardFollowing() {
    return _employeeCard(
      name: 'Rajesh Kumar',
      id: 'MR001',
      status: 'Following Plan',
      statusColor: Colors.green,
      statusIcon: Icons.check,
      statusIconBg: Colors.green.shade700,
      locations: ['Mumbai', 'Pune'],
      info: '8 Doctors | 2 Retailers',
      progress: 0.8,
      progressColor: Colors.deepPurple,
      showEndIconForLocations: true,
    );
  }

  Widget _employeeCardDeviated() {
    return _employeeCard(
      name: 'Priya Sharma',
      id: 'MR002',
      status: 'Deviated',
      statusColor: Colors.orange,
      statusIcon: Icons.warning,
      statusIconBg: Colors.orange,
      locations: ['Actual: Mysore'],
      info: '5 Doctors | 1 Stockist\nReason: Emergency client request',
      progress: 0.6,
      progressColor: Colors.orange,
      showPlannedActual: true,
      plannedLocation: 'Bangalore',
      showApprove: true,
    );
  }

  Widget _employeeCardFollowingFull() {
    return _employeeCard(
      name: 'Amit Patel',
      id: 'MR003',
      status: 'Following Plan',
      statusColor: Colors.green,
      statusIcon: Icons.check,
      statusIconBg: Colors.green.shade700,
      locations: ['Pune', 'Nashik'],
      info: '6 Doctors',
      progress: 1.0,
      progressColor: Colors.green,
    );
  }

  Widget _employeeCardNotStarted() {
    return _employeeCard(
      name: 'Sneha Reddy',
      id: 'MR004',
      status: 'Not Started',
      statusColor: Colors.amber,
      statusIcon: Icons.star,
      statusIconBg: Colors.green.shade700,
      locations: ['Aurangabad'],
      info: '4 Doctors | 1 Retailer',
      progress: 0.0,
      progressColor: Colors.grey,
    );
  }

  Widget _employeeCard({
    required String name,
    required String id,
    required String status,
    required Color statusColor,
    required List<String> locations,
    required String info,
    required double progress,
    required Color progressColor,
    required IconData statusIcon,
    required Color statusIconBg,
    bool showEndIconForLocations = false,
    bool showApprove = false,
    bool showPlannedActual = false,
    String plannedLocation = '',
    String actualLocation = '',
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ───────── Header: Avatar, Name & Status ─────────
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18), // same as radius
                child: Image.asset(
                  'assets/images/human.jpg', // your image path
                  width: 36, // diameter = 2 * radius
                  height: 36,
                  fit: BoxFit.cover,
                ),
              ),

              // const CircleAvatar(radius: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '$name | MR ID: $id',
                  style: AppTextStyles.semiBold,
                  // style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      status,
                      style: AppTextStyles.statusText.copyWith(
                        color: statusColor,
                      ),
                    ),

                    /* Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),*/
                    const SizedBox(width: 6),
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: statusIconBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(statusIcon, size: 12, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ───────── Planned / Actual Row ─────────
          // ───────── Planned + Location Chips + End Icon ─────────
          Padding(
            padding: const EdgeInsets.only(left: 46, right: 0, bottom: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side: Planned + Chips
                Expanded(
                  child: Row(
                    children: [
                      if (showPlannedActual)
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black,
                            ),
                            children: [
                              const TextSpan(text: 'Planned: '),
                              TextSpan(
                                text: plannedLocation,
                                style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (showPlannedActual) const SizedBox(width: 8),
                      Expanded(
                        child: Wrap(
                          spacing: 8,
                          children: locations
                              .map(
                                (e) => Chip(
                                  backgroundColor: const Color(0xFFECE9EB),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  label: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.location_on,
                                        size: 14,
                                        color: Color(0xFF4A3B64),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        e,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),

                // Right side: optional icon at end of row
                if (showEndIconForLocations)
                  const Icon(
                    Icons.open_in_new,
                    size: 18,
                    color: Colors.deepPurple,
                  ),
              ],
            ),
          ),

          /* if (showPlannedActual)
            Padding(
              padding: const EdgeInsets.only(left: 46, bottom: 4),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 12, color: Colors.black),
                      children: [
                        const TextSpan(text: 'Planned: '),
                        TextSpan(
                          text: plannedLocation,
                          style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ),

          // ───────── Location Chips ─────────
          Padding(
            padding: const EdgeInsets.only(left: 46, right: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    children: locations
                        .map(
                          (e) => Chip(
                            backgroundColor: const Color(0xFFECE9EB),
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            visualDensity: VisualDensity.compact,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            label: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.location_on, size: 14, color: Color(0xFF4A3B64)),
                                const SizedBox(width: 4),
                                Text(e, style: const TextStyle(fontSize: 12)),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                if (showEndIconForLocations) const Icon(Icons.open_in_new, size: 18, color: Colors.deepPurple),
              ],
            ),
          ),*/
          const SizedBox(height: 6),

          // ───────── Info Text ─────────
          Padding(
            padding: const EdgeInsets.only(left: 46, right: 0),
            child: Text(info, style: const TextStyle(fontSize: 13)),
          ),

          const SizedBox(height: 10),

          // ───────── Progress & Buttons ─────────
          Padding(
            padding: const EdgeInsets.only(left: 46, right: 0),
            child: showApprove
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: progress,
                                color: progressColor,
                                backgroundColor: Colors.grey.shade300,
                                minHeight: 8,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              elevation: 2,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                                side: const BorderSide(color: Colors.grey),
                              ),
                            ),
                            child: const Text(
                              'View Details',
                              style: AppTextStyles.buttonTextdetail,
                            ),

                            /* const Text(
                              'View Details',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),*/
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () {},
                            child: const Text('Approve'),
                          ),
                        ],
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progress,
                            color: progressColor,
                            backgroundColor: Colors.grey.shade300,
                            minHeight: 8,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          elevation: 2,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                            side: const BorderSide(color: Colors.grey),
                          ),
                        ),
                        child: const Text(
                          'View Details',
                          style: AppTextStyles.buttonTextdetail,
                        ),

                        /* const Text(
                          'View Details',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),*/
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  /* Widget _employeeCard({
    required String name,
    required String id,
    required String status,
    required Color statusColor,
    required List<String> locations,
    required String info,
    required double progress,
    required Color progressColor,
    required IconData statusIcon,
    required Color statusIconBg,
    bool showEndIconForLocations = false,
    bool showApprove = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text('$name | MR ID: $id', style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      status,
                      style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 6),

                    // ✅ ICON ON RIGHT
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(color: statusIconBg, shape: BoxShape.circle),
                      child: Icon(statusIcon, size: 12, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 46, right: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // ✅ chips on left, icon on right
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    children: locations
                        .map(
                          (e) => Chip(
                            backgroundColor: const Color(0xFFECE9EB),
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            visualDensity: VisualDensity.compact,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            label: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.location_on, size: 14, color: Color(0xFF4A3B64)),
                                const SizedBox(width: 4),
                                Text(e, style: const TextStyle(fontSize: 12)),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                if (showEndIconForLocations)
                  Icon(Icons.open_in_new, size: 18, color: Colors.deepPurple), // ✅ icon on right
              ],
            ),
          ),

          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 46, right: 0),
            child: Text(info, style: const TextStyle(fontSize: 13)),
          ),
          const SizedBox(height: 10),

          // Conditional layout: if there are two buttons, keep the buttons on the next line;
          // otherwise keep the progress + View Details on the same row (previous behavior).
          Padding(
            padding: const EdgeInsets.only(left: 46, right: 0),
            child: showApprove
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Progress row with percentage aligned to its right
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: progress,
                                color: progressColor,
                                backgroundColor: Colors.grey.shade300,
                                minHeight: 8,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              // View details action
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              elevation: 2,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                            ),
                            child: const Text('View Details', style: TextStyle(fontWeight: FontWeight.w600)),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(onPressed: () {}, child: const Text('Approve')),
                        ],
                      ),
                    ],
                  )
                : Row(
                    children: [
                      // Single-row layout: progress + percentage + View Details
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progress,
                            color: progressColor,
                            backgroundColor: Colors.grey.shade300,
                            minHeight: 8,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          elevation: 2,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        ),
                        child: const Text('View Details', style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }*/

  // ───────── BOTTOM STATS ─────────
  Widget _bottomStats() {
    return Container(
      width: double.infinity, // ✅ full width
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center, // ✅ center all children
        children: const [
          Text('BOTTOM STAT BAR', style: AppTextStyles.bottomBarTitle),
          const SizedBox(height: 4),
          Text(
            'Total: 12  |  On Track: 8  |  Deviated: 4',
            style: AppTextStyles.semiBold,
          ),

          /* Text(
            'BOTTOM STAT BAR', // Title
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Total: 12  |  On Track: 8  |  Deviated: 4',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),*/
        ],
      ),
    );
  }

  /* Widget _bottomStats() {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Summary', // ✅ Title for bottom stats
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          SizedBox(height: 4), // small spacing between title and stats
          Text('Total: 12  |  On Track: 8  |  Deviated: 4', style: TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }*/

  /*  Widget _bottomStats() {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: const Text('Total: 12  |  On Track: 8  |  Deviated: 4', style: TextStyle(fontWeight: FontWeight.w600)),
    );
  }*/
}

// ───────── FILTER CHIP ─────────
class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color? color;

  const _FilterChip(this.label, {this.selected = false, this.color});

  @override
  Widget build(BuildContext context) {
    final bgColor = selected
        ? const Color(0xFF4A3B64)
        : color?.withOpacity(0.18) ?? Colors.grey.shade200;

    return RawChip(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      label: Text(label),
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black87,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      elevation: selected ? 1 : 0,
    );
  }
}
