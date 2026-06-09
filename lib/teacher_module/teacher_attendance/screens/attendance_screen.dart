import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart'; // ✅ Added
import 'package:edudibon_flutter_bloc/teacher_module/teacher_attendance/bloc/attendance_bloc/attendance_bloc.dart'
    show AttendancesBloc, LoadAttendanceOptions;
import 'package:edudibon_flutter_bloc/teacher_module/teacher_attendance/screens/performance_screen.dart'
    show PerformanceScreen;
import 'package:edudibon_flutter_bloc/teacher_module/teacher_attendance/screens/view_attendance.dart'
    show ViewAttendanceScreen;
import 'package:edudibon_flutter_bloc/widgets/two_row_custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_routes.dart';

class AttendancePerformanceScreen extends StatelessWidget {
  const AttendancePerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    return BlocProvider(
      create: (context) => AttendancesBloc()..add(LoadAttendanceOptions()),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: TwoRowCustomAppBar(pageTitle: "Attendance & Performance"),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: AppSizes.instance.width * 0.02), //  Responsive
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()=>context.push(AppRoutes.teacherAttendance),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Student Attendance',
                          style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeXl,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: AppSizes.instance.width * 0.02 /*ScreenUtilHelper.scaleHeight(20)*/), //  Responsive
                           //  Responsive
                        SizedBox(
                          width: AppSizes.instance.width * 0.6,
                          /*ScreenUtilHelper.scaleWidth(234),*/ //  Responsive
                          height: AppSizes.instance.width * 0.6,
                          /*ScreenUtilHelper.scaleHeight(180),*/ //  Responsive
                          child: Image.asset(
                            'assets/images/student_attendance.png',
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSizes.instance.height * 0.01), //  Responsive
                  GestureDetector(
                    onTap: ()=>context.push(AppRoutes.teacherPerformance),
                    child: Column(
                      children: [
                        Text(
                          'Student Performance',
                          style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeXl,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: AppSizes.instance.width * 0.02), //  Responsive
                        SizedBox(
                          width: AppSizes.instance.width * 0.6,
                          height: AppSizes.instance.width * 0.6,
                          child: Image.asset(
                            'assets/images/student_performance.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
