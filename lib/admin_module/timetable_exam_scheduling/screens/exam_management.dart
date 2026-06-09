// Your updated exam_schedule_page.dart file

import 'package:edudibon_flutter_bloc/admin_module/timetable_exam_scheduling/screens/view_exam_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ✅ STEP 1: Import the necessary helpers
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/screen_util_helper.dart';


// ✅ NEW: Import the CustomTabBarForAll widget
import '../../../teacher_module/teacher_assessment/widgets/custom_tab_bar.dart';
import '../../../widgets/tab_bart_widget.dart';
import 'exam_schedule_screen.dart';
import 'view_details_screen.dart'; // ✅ Make sure this import is correct

class ExamSchedulePage extends StatefulWidget {
  const ExamSchedulePage({Key? key}) : super(key: key);

  @override
  State<ExamSchedulePage> createState() => _ExamSchedulePageState();
}

class _ExamSchedulePageState extends State<ExamSchedulePage> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize the helper
    ScreenUtilHelper.init(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(context),
              SizedBox(height: ScreenUtilHelper.height(5)),
              _buildBackButton(), // Contains Fix #2
              SizedBox(height: ScreenUtilHelper.height(24)),
              // ✅ UPDATED: Replaced the custom tab bar with CustomTabBarForAll
              CustomTabBarForAll(
                selectedIndex: _selectedTabIndex,
                options: const ['Exam Schedule', 'View Exam Details'],
                onTabSelected: (index) {
                  setState(() {
                    _selectedTabIndex = index;
                  });
                },
              ),
              SizedBox(height: ScreenUtilHelper.height(24)),
              Expanded(child: _buildTabContent()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          'assets/images/edudibon.png',
          height: ScreenUtilHelper.height(50),
          width: ScreenUtilHelper.width(115),
          fit: BoxFit.contain,
        ),
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {},
        ),
      ],
    );
  }

  // ✅ FIX #2: Wrapped Text with Flexible
  Widget _buildBackButton() {
    return Row(
      children: [
        GestureDetector(
          onTap: () => GoRouter.of(context).pop(),
          child: Icon(Icons.arrow_back_ios_new, size: ScreenUtilHelper.scaleAll(20)),
        ),
        SizedBox(width: ScreenUtilHelper.width(8)),
        Flexible(
          child: Text(
            'Exam Management',
            style: TextStyle(
              fontSize: ScreenUtilHelper.fontSize(20),
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildTabContent() {
    // ✅ UPDATED: The correct screen is now returned for each tab index.
    if (_selectedTabIndex == 0) {
      return const ExamScheduleScreen ();
    } else {
      return const ExamTimetableUi();
    }
  }
}
