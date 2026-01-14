import 'package:flutter/material.dart';
import '/components/color.dart';

class ApproveRejectToursScreen extends StatefulWidget {
  const ApproveRejectToursScreen({super.key});

  @override
  State<ApproveRejectToursScreen> createState() =>
      _ApproveRejectToursScreenState();
}

class _ApproveRejectToursScreenState extends State<ApproveRejectToursScreen> {
  int _selectedDecision =
      0; // 0: Approve, 1: Reject, 2: Approve with Modifications
  final TextEditingController _commentsController = TextEditingController();
  final List<bool> _recommendations = [false, false, false, false, false];
  final List<bool> _notifications = [true, true, false]; // Email, App, SMS

  @override
  void dispose() {
    _commentsController.dispose();
    super.dispose();
  }

  // Helper method for responsive font sizing
  double _responsiveFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // Base width for scaling
    const baseWidth = 375.0;
    double scaleFactor = screenWidth / baseWidth;

    // Adjust for landscape
    if (isLandscape) {
      scaleFactor *= 0.9; // Reduce by 10% in landscape
      if (screenHeight < 400) {
        scaleFactor *= 0.75;
      } else if (screenHeight < 500) {
        scaleFactor *= 0.85;
      }
    } else {
      // Portrait adjustments
      if (screenWidth < 320) {
        scaleFactor = 0.85;
      } else if (screenWidth < 360) {
        scaleFactor = 0.9;
      } else if (screenWidth < 400) {
        scaleFactor = 0.95;
      }
    }

    return (baseSize * scaleFactor).clamp(10.0, baseSize * 1.2);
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

  // Tour data
  final List<Map<String, dynamic>> _selectedTours = [
    {
      'date': 'Dec 12 (Fri)',
      'location': 'HQ Bangalore',
      'contacts': 8,
      'doctors': 5,
      'retailers': 2,
      'stockists': 1,
      'budget': '₹1,200',
    },
    {
      'date': 'Dec 15 (Mon)',
      'location': 'HQ Bangalore',
      'contacts': 6,
      'doctors': 4,
      'retailers': 2,
      'stockists': 0,
      'budget': '₹900',
    },
    {
      'date': 'Dec 18 (Thu)',
      'location': 'Ex HQ Tumkur',
      'contacts': 5,
      'doctors': 3,
      'retailers': 1,
      'stockists': 1,
      'budget': '₹1,500',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final appBarHeight = isLandscape ? 48.0 : 56.0;

    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      appBar: _buildAppBar(context, appBarHeight),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: _responsiveSpacing(context, 12)),
                  _buildEmployeeInfoCard(context),
                  SizedBox(height: _responsiveSpacing(context, 12)),
                  _buildSelectedToursInfo(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildDecisionCard(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildCommentsCard(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildRecommendationsCard(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildNotificationsCard(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildToursBeingReviewedCard(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildPerformanceContextCard(context),
                  SizedBox(height: _responsiveSpacing(context, 16)),
                  _buildActionConfirmationCard(context),
                  SizedBox(
                    height:
                        MediaQuery.of(context).padding.bottom +
                        _responsiveSpacing(context, 100),
                  ),
                ],
              ),
            ),
          ),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, double height) {
    return AppBar(
      elevation: 0,
      toolbarHeight: height,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.darkPurple, AppColors.darkPurple],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Approve/Reject Tours',
        style: TextStyle(
          color: Colors.white,
          fontSize: _responsiveFontSize(context, 18),
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: false,
    );
  }

  Widget _buildEmployeeInfoCard(BuildContext context) {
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
              children: [
                Text(
                  'Employee: Rajesh Kumar',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 15),
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: _responsiveSpacing(context, 4)),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Territory: ',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 15),
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                      TextSpan(
                        text: 'Koramangala Zone',
                        style: TextStyle(
                          fontSize: _responsiveFontSize(context, 15),
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedToursInfo(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_responsiveSpacing(context, 12)),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today,
            color: Colors.blue.shade700,
            size: _responsiveFontSize(context, 20),
          ),
          SizedBox(width: _responsiveSpacing(context, 12)),
          Text(
            '3 tours selected',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 13),
                color: Colors.black87,
              ),
              children: const [
                TextSpan(
                  text: 'Dates: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w600, // Bold label
                  ),
                ),
                TextSpan(
                  text: 'Dec 12, 15, 18',
                  style: TextStyle(
                    fontWeight: FontWeight.w400, // Same as now
                  ),
                ),
              ],
            ),
          ),

          /*Text(
            'Dates: Dec 12, 15, 18',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 13),
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),*/
        ],
      ),
    );
  }

  Widget _buildDecisionCard(BuildContext context) {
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
            'Decision',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 15),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          _buildRadioOption(
            context,
            index: 0,
            title: 'Approve Selected Tours',
            icon: Icons.check_circle,
            iconColor: Colors.green,
          ),
          SizedBox(height: _responsiveSpacing(context, 4)),
          _buildRadioOption(
            context,
            index: 1,
            title: 'Reject Selected Tours',
            icon: Icons.cancel,
            iconColor: Colors.red,
          ),
          SizedBox(height: _responsiveSpacing(context, 4)),
          _buildRadioOption(
            context,
            index: 2,
            title: 'Approve with Modifications',
            icon: Icons.edit,
            iconColor: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildRadioOption(
    BuildContext context, {
    required int index,
    required String title,
    required IconData icon,
    required Color iconColor,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedDecision = index;
        });
      },
      child: Row(
        children: [
          Radio<int>(
            value: index,
            groupValue: _selectedDecision,
            onChanged: (value) {
              setState(() {
                _selectedDecision = value!;
              });
            },
            activeColor: AppColors.darkPurple,
          ),
          Icon(icon, color: iconColor, size: _responsiveFontSize(context, 18)),
          SizedBox(width: _responsiveSpacing(context, 8)),
          Text(
            title,
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentsCard(BuildContext context) {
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
            'Comments (Optional)',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          TextField(
            controller: _commentsController,
            maxLines: 4,
            maxLength: 500,
            decoration: InputDecoration(
              hintText: 'Add your comments or feedback...',
              hintStyle: TextStyle(
                fontSize: _responsiveFontSize(context, 13),
                color: Colors.grey.shade600,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.darkPurple, width: 2),
              ),
              contentPadding: EdgeInsets.all(_responsiveSpacing(context, 12)),
              counterStyle: TextStyle(
                fontSize: _responsiveFontSize(context, 12),
                color: Colors.grey.shade600,
              ),
            ),
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 13),
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationsCard(BuildContext context) {
    final recommendations = [
      'Reduce number of contacts',
      'Adjust visit timings',
      'Change route sequence',
      'Add more contacts',
      'Review budget allocation',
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
            'Recommendations',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 15),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          ...List.generate(
            recommendations.length,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: _responsiveSpacing(context, 4)),
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: _recommendations[index],
                onChanged: (value) {
                  setState(() {
                    _recommendations[index] = value ?? false;
                  });
                },
                activeColor: AppColors.darkPurple,
                title: Text(
                  recommendations[index],
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 13),
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsCard(BuildContext context) {
    final notifications = [
      'Email notification',
      'App notification',
      'SMS notification',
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
            'Notifications',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 15),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          ...List.generate(
            notifications.length,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: _responsiveSpacing(context, 4)),
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: _notifications[index],
                onChanged: (value) {
                  setState(() {
                    _notifications[index] = value ?? false;
                  });
                },
                activeColor: AppColors.darkPurple,
                title: Text(
                  notifications[index],
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 13),
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToursBeingReviewedCard(BuildContext context) {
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
            'Tours Being Reviewed',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 15),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          ...List.generate(_selectedTours.length, (index) {
            final tour = _selectedTours[index];
            return Padding(
              padding: EdgeInsets.only(bottom: _responsiveSpacing(context, 12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${index + 1}. ${tour['date']} - ${tour['location']} - ${tour['contacts']} Contacts',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 14),
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: _responsiveSpacing(context, 4)),
                  Text(
                    'Doctors: ${tour['doctors']}, Retailers: ${tour['retailers']}, Stockists: ${tour['stockists']}',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 12),
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: _responsiveSpacing(context, 2)),
                  Text(
                    'Budget: ${tour['budget']}',
                    style: TextStyle(
                      fontSize: _responsiveFontSize(context, 12),
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                  if (index < _selectedTours.length - 1)
                    Padding(
                      padding: EdgeInsets.only(
                        top: _responsiveSpacing(context, 8),
                      ),
                      child: Divider(color: Colors.grey.shade300),
                    ),
                ],
              ),
            );
          }),
          // Thin divider after tours list
          Padding(
            padding: EdgeInsets.only(
              top: _responsiveSpacing(context, 12),
              bottom: _responsiveSpacing(context, 12),
            ),
            child: Divider(color: Colors.grey.shade300, thickness: 1),
          ),
          // Total Summary content merged here
          Text(
            'Total Summary',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 15),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Tours: 3',
                      style: TextStyle(
                        fontSize: _responsiveFontSize(context, 14),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: _responsiveSpacing(context, 8)),
                    Text(
                      'Total Contacts: 19',
                      style: TextStyle(
                        fontSize: _responsiveFontSize(context, 14),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Budget: ₹3,600',
                      style: TextStyle(
                        fontSize: _responsiveFontSize(context, 14),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: _responsiveSpacing(context, 8)),
                    Text(
                      'Total Distance: 78 km',
                      style: TextStyle(
                        fontSize: _responsiveFontSize(context, 14),
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceContextCard(BuildContext context) {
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
            'Performance Context Card',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          Text(
            'Previous Month Success: 94%',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 13),
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 8)),
          Text(
            'Avg Contacts per Tour: 7.2',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 13),
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 8)),
          Row(
            children: [
              Text(
                'Status: ',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 13),
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: _responsiveFontSize(context, 18),
              ),
              SizedBox(width: _responsiveSpacing(context, 4)),
              Text(
                'Within normal range',
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 13),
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

  Widget _buildActionConfirmationCard(BuildContext context) {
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
          // Title in first row
          Text(
            'Action Confirmation Card',
            style: TextStyle(
              fontSize: _responsiveFontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: _responsiveSpacing(context, 12)),
          // Content in second row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Colors.amber.shade700,
                size: _responsiveFontSize(context, 24),
              ),
              SizedBox(width: _responsiveSpacing(context, 12)),
              Expanded(
                child: Text(
                  'This action will send notification to the employee and update the tour plan status.',
                  style: TextStyle(
                    fontSize: _responsiveFontSize(context, 13),
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: _responsiveSpacing(context, 16),
        right: _responsiveSpacing(context, 16),
        top: _responsiveSpacing(context, 12),
        bottom:
            MediaQuery.of(context).padding.bottom +
            _responsiveSpacing(context, 12),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 16),
                vertical: _responsiveSpacing(context, 14),
              ),
              side: BorderSide(color: Colors.grey.shade400, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 13),
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          SizedBox(width: _responsiveSpacing(context, 8)),
          OutlinedButton(
            onPressed: () {
              // Handle save draft
            },
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: _responsiveSpacing(context, 16),
                vertical: _responsiveSpacing(context, 14),
              ),
              side: BorderSide(color: AppColors.darkPurple, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Save Draft',
              style: TextStyle(
                fontSize: _responsiveFontSize(context, 13),
                fontWeight: FontWeight.w600,
                color: AppColors.darkPurple,
              ),
            ),
          ),
          SizedBox(width: _responsiveSpacing(context, 8)),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // Handle confirm & submit
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF43A047),
                padding: EdgeInsets.symmetric(
                  vertical: _responsiveSpacing(context, 14),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: Text(
                'Confirm & Submit',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: _responsiveFontSize(context, 13),
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
