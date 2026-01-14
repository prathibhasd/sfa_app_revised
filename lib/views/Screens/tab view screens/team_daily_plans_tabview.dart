import 'package:flutter/material.dart';
import '/components/color.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../tour planner/calendar/tourplannermob.dart';

class TeamDailyPlansPage extends StatelessWidget {
  TeamDailyPlansPage({super.key});

  static const double _radius = 20;
  final cards = [
    const _EmployeeCard.following(
      name: 'Rajesh Kumar',
      id: 'MR001',
      locations: ['Mumbai', 'Pune'],
      info: '8 Doctors | 2 Retailers',
      progress: 0.8,
    ),
    const _EmployeeCard.following(
      name: 'Amit Patel',
      id: 'MR003',
      locations: ['Pune', 'Nashik'],
      info: '6 Doctors',
      progress: 1,
    ),
    const _EmployeeCard.deviated(
      name: 'Priya Sharma',
      id: 'MR002',
      planned: 'Bangalore',
      actual: 'Mysore',
      info: '5 Doctors | 1 Stockist',
      reason: 'Emergency client request',
      progress: 0.6,
    ),
    const _EmployeeCard.notStarted(
      name: 'Sneha Reddy',
      id: 'MR004',
      locations: ['Aurangabad'],
      info: '4 Doctors | 1 Retailer',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: Column(
        children: [
          _HeaderAndFilters(),
          const SizedBox(height: 12),

          /// GRID (2 columns like tablet)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: MasonryGridView.count(
                    crossAxisCount: 2, // Tablet = 2 columns
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return cards[index];
                    },
                  ),
                ),
              ),

              /*
               GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.9,
                children: const [
                  _EmployeeCard.following(
                    name: 'Rajesh Kumar',
                    id: 'MR001',
                    locations: ['Mumbai', 'Pune'],
                    info: '8 Doctors | 2 Retailers',
                    progress: 0.8,
                  ),
                  _EmployeeCard.following(
                    name: 'Amit Patel',
                    id: 'MR003',
                    locations: ['Pune', 'Nashik'],
                    info: '6 Doctors',
                    progress: 1,
                  ),
                  _EmployeeCard.deviated(
                    name: 'Priya Sharma',
                    id: 'MR002',
                    planned: 'Bangalore',
                    actual: 'Mysore',
                    info:
                        '5 Doctors | 1 Stockist\nReason: Emergency client request',
                    progress: 0.6,
                  ),
                  _EmployeeCard.notStarted(
                    name: 'Sneha Reddy',
                    id: 'MR004',
                    locations: ['Aurangabad'],
                    info: '4 Doctors | 1 Retailer',
                  ),
                ],
              ),*/
            ),
          ),

          _BottomStatsBar(),
        ],
      ),
    );
  }
}

//
// ───────────────────────── HEADER + FILTERS ─────────────────────────
//
class _HeaderAndFilters extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: 190,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 130,
            padding: EdgeInsets.fromLTRB(16, top + 6, 16, 12),
            decoration: const BoxDecoration(
              color: AppColors.darkPurple,
              // gradient: LinearGradient(colors: [Color.fromARGB(255, 41, 1, 38), Color(0xFF4A2B7C)]),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.arrow_back, color: Colors.white),
                    SizedBox(width: 12),
                    Text(
                      'Team Daily Plans',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.filter_alt_outlined, color: Colors.white),
                    SizedBox(width: 14),

                    Icon(Icons.search, color: Colors.white), // 🔍 Search icon
                    const SizedBox(width: 14),

                    CircleAvatar(radius: 16),
                  ],
                ),
              ],
            ),
          ),

          /// SELECT DATE TEXT (left aligned)
          Positioned(
            left: 16,
            right: 16,
            bottom: 94, // 👈 slightly above date selector
            child: Text(
              'Select Date',
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          /// DATE SELECTOR + FILTER TABS (single compact row)
          Positioned(
            left: 16,
            right: 16,
            bottom: 36,
            child: Row(
              children: [
                // Compact Date Selector (fixed width)
                SizedBox(
                  width: 220,
                  child: _HangingContainer(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.chevron_left),
                        SizedBox(width: 8),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Dec 20, 2025',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              'Friday',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Filter chips (fills remaining space)
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: const [
                        _FilterChip('All (12)', selected: true),
                        _FilterChip('On Plan (8)'),
                        _FilterChip('Deviated (4)', color: Colors.orange),
                        _FilterChip('Pending (2)', color: Colors.amber),
                      ],
                    ),
                  ),
                ),

                /* Expanded(
                  child: _HangingContainer(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: const [
                          _FilterChip('All (12)', selected: true),
                          _FilterChip('On Plan (8)'),
                          _FilterChip('Deviated (4)', color: Colors.orange),
                          _FilterChip('Pending (2)', color: Colors.amber),
                        ],
                      ),
                    ),
                  ),
                ),*/
                const SizedBox(width: 8),
                _IconBox(Icons.upload),
                const SizedBox(width: 8),
                _IconBox(Icons.refresh),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HangingContainer extends StatelessWidget {
  final Widget child;
  const _HangingContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }
}

class _IconBox extends StatelessWidget {
  final IconData icon;
  const _IconBox(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
      ),
      child: Icon(icon),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color? color;

  const _FilterChip(this.label, {this.selected = false, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: selected
            ? const Color(0xFF4A2B7C)
            : color?.withOpacity(.25) ?? Colors.grey.shade200,
        labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

//
// ───────────────────────── EMPLOYEE CARD ─────────────────────────
//
class _EmployeeCard extends StatelessWidget {
  final String name, id, info;
  final List<String>? locations;
  final String? planned, actual, reason;
  final double progress;
  final Color statusColor;
  final String status;
  final bool showApprove;

  const _EmployeeCard.following({
    required this.name,
    required this.id,
    required this.locations,
    required this.info,
    required this.progress,
  }) : planned = null,
       actual = null,
       reason = null,
       status = 'Following Plan',
       statusColor = Colors.green,
       showApprove = false;

  const _EmployeeCard.deviated({
    required this.name,
    required this.id,
    required this.planned,
    required this.actual,
    required this.info,
    this.reason,
    required this.progress,
  }) : locations = null,
       status = 'Deviated',
       statusColor = Colors.orange,
       showApprove = true;

  const _EmployeeCard.notStarted({
    required this.name,
    required this.id,
    required this.locations,
    required this.info,
  }) : planned = null,
       actual = null,
       reason = null,
       progress = 0,
       status = 'Not Started',
       statusColor = Colors.amber,
       showApprove = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child:
          // IntrinsicHeight(
          // This makes the container wrap content height
          // child:
          Column(
            mainAxisSize:
                MainAxisSize.min, // Important: minimizes vertical space
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                children: [
                  const CircleAvatar(radius: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '$name | MR ID: $id',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (status == 'Following Plan')
                          Icon(
                            Icons.check_circle,
                            size: 14,
                            color: statusColor,
                          ),
                        if (status == 'Deviated')
                          Icon(Icons.warning, size: 14, color: statusColor),
                        const SizedBox(width: 4),
                        Text(
                          status,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              /// LOCATIONS / PLANNED-ACTUAL
              if (locations != null)
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: locations!
                      .map(
                        (e) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.location_on, size: 12),
                              const SizedBox(width: 4),
                              Text(e, style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),

              if (planned != null) ...[
                Row(
                  children: [
                    const Text('Planned: ', style: TextStyle(fontSize: 13)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        planned!,
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text('Actual: ', style: TextStyle(fontSize: 13)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        actual!,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 8),

              Text(info, style: const TextStyle(fontSize: 13)),

              if (reason != null) ...[
                const SizedBox(height: 4),
                Text(
                  'Reason: $reason',
                  style: const TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: Colors.black87,
                  ),
                ),
              ],

              const SizedBox(height: 10),

              /// PROGRESS + ACTIONS
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.grey.shade300,
                        color: statusColor,
                        minHeight: 6,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TourPlannerScreen(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'View Details',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  if (showApprove) ...[
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.darkPurple,
                        /* const Color.fromARGB(
                          255,
                          103,
                          91,
                          124,
                        ),*/
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Approve',
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
      // ),
    );
  }
}
/*class _EmployeeCard extends StatelessWidget {
  final String name, id, info;
  final List<String>? locations;
  final String? planned, actual;
  final double progress;
  final Color statusColor;
  final String status;
  final bool showApprove;

  const _EmployeeCard.following({
    required this.name,
    required this.id,
    required this.locations,
    required this.info,
    required this.progress,
  }) : planned = null,
       actual = null,
       status = 'Following Plan',
       statusColor = Colors.green,
       showApprove = false;

  const _EmployeeCard.deviated({
    required this.name,
    required this.id,
    required this.planned,
    required this.actual,
    required this.info,
    required this.progress,
  }) : locations = null,
       status = 'Deviated',
       statusColor = Colors.orange,
       showApprove = true;

  const _EmployeeCard.notStarted({
    required this.name,
    required this.id,
    required this.locations,
    required this.info,
  }) : planned = null,
       actual = null,
       progress = 0,
       status = 'Not Started',
       statusColor = Colors.amber,
       showApprove = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              const CircleAvatar(radius: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '$name | MR ID: $id',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Chip(
                label: Text(status),
                backgroundColor: statusColor.withOpacity(.15),
                labelStyle: TextStyle(color: statusColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          /// LOCATIONS / PLANNED-ACTUAL
          if (locations != null)
            Wrap(
              spacing: 6,
              children: locations!.map((e) => Chip(label: Text(e))).toList(),
            ),
          if (planned != null)
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black),
                children: [
                  const TextSpan(text: 'Planned: '),
                  TextSpan(
                    text: planned!,
                    style: const TextStyle(
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const TextSpan(text: '   Actual: '),
                  TextSpan(text: actual!),
                ],
              ),
            ),

          const SizedBox(height: 6),
          Text(info),

          const SizedBox(height: 6),

          /// PROGRESS + ACTIONS
          Row(
            children: [
              Expanded(child: LinearProgressIndicator(value: progress)),
              const SizedBox(width: 8),
              Text('${(progress * 100).toInt()}%'),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: () {},
                child: const Text('View Details'),
              ),
              if (showApprove) ...[
                const SizedBox(width: 8),
                ElevatedButton(onPressed: () {}, child: const Text('Approve')),
              ],
            ],
          ),
        ],
      ),
    );
  }
}*/

//
// ───────────────────────── BOTTOM BAR ─────────────────────────
//

class _BottomStatsBar extends StatelessWidget {
  const _BottomStatsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // ✅ full screen width
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      color: AppColors.darkPurple,
      // color: const Color.fromARGB(255, 50, 5, 64),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          // 🔹 Constant text above total
          Text(
            'BOTTOM STATS BAR',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6),

          // 🔹 Total stats text
          Text(
            'Total Team: 12  |  On Track: 8  |  Deviated: 4  |  Pending: 2',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
