import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/screen_util_helper.dart';

class ScheduleTabWidget extends StatelessWidget {
  const ScheduleTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Wrap the entire content in a SingleChildScrollView to prevent render overflow issues.
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtilHelper.width(16),
        ),
        child: Column(
          children: [
            // Your existing content here.
            // ...
            SizedBox(height: ScreenUtilHelper.height(20)),
            Text(
              "Schedule Tab Content",
              style: TextStyle(
                fontSize: ScreenUtilHelper.fontSize(20),
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(10)),
            Text(
              "This content is now properly constrained and scrollable.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ScreenUtilHelper.fontSize(14),
                color: AppColors.slate,
              ),
            ),
            // Add more content here as needed, and it will be scrollable.
            SizedBox(height: ScreenUtilHelper.height(200)),
            const Text("Scroll to see more!"),
            SizedBox(height: ScreenUtilHelper.height(200)),
            const Text("End of content."),
          ],
        ),
      ),
    );
  }
}
