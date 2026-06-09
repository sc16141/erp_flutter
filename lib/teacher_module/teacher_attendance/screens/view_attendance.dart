import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart'; // ✅ Required
import 'package:edudibon_flutter_bloc/widgets/two_row_custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_routes.dart';


class ViewAttendanceScreen extends StatelessWidget {
  const ViewAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ Initialize helper

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: TwoRowCustomAppBar(pageTitle: "Attendance"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.instance.width * 0.05,
          /* ScreenUtilHelper.width(16),*/ // ScreenUtilHelper
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: AppSizes.instance.height * 0.03
              /*ScreenUtilHelper.height(25)*/), // ScreenUtilHelper
            Column(
              children: [
                _AttendanceTile(
                  title: 'Update Attendance',
                  onTap: () =>context.push(AppRoutes.updateAttendance),

                ),
                SizedBox(height: AppSizes.instance.height * 0.025
                  /*ScreenUtilHelper.height(20)*/), // ScreenUtilHelper
                _AttendanceTile(
                  title: 'Attendance Details',
                  onTap: () =>context.push(AppRoutes.attendanceDetails),

                ),
                SizedBox(height: AppSizes.instance.height * 0.025
                  /*ScreenUtilHelper.height(20)*/), // ScreenUtilHelper
                _AttendanceTile(
                  title: 'Attendance Report',
                  onTap: () =>context.push(AppRoutes.attendanceReport),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AttendanceTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _AttendanceTile({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: AppSizes.instance.width * 0.9,
          /*ScreenUtilHelper.width(310),*/ // ScreenUtilHelper
          height: AppSizes.instance.height * 0.1,
          /*ScreenUtilHelper.height(78),*/ // ScreenUtilHelper
          decoration: BoxDecoration(
            color: AppColors.primaryMedium.withAlpha(12),
            border: Border.all(color: AppColors.primaryMedium.withAlpha(36),width: 1),
            borderRadius: BorderRadius.circular(
              ScreenUtilHelper.radius(5), // ScreenUtilHelper
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(AppSizes.instance.width * 0.04), // ScreenUtilHelper
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                    fontSize: AppSizes.fontSizeXl,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: AppColors.black, size: AppSizes.iconLg ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
