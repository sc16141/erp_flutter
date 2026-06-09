import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/time_table_widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/two_row_custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart';
import '../bloc/attendance_report_bloc/attendance_report_bloc.dart';
import 'date_vise_view.dart';
import 'monthly_view.dart';
import 'weekly_view.dart';

class AttendanceReportScreen extends StatelessWidget {
  const AttendanceReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return BlocProvider(
      create: (context) => AttendanceReportBloc()
        ..add(
          LoadAttendanceReport(
            selectedClass: 'Class XA',
            fromDate: DateTime(2025, 1, 6),
            toDate: DateTime(2025, 1, 13),
            tabIndex: 0,
          ),
        ),
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          backgroundColor: AppColors.white,
          appBar: TwoRowCustomAppBar(pageTitle: "Attendance Report"),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: AppSizes.sm,
                    //top: ScreenUtilHelper.scaleHeight(16),
                /*ScreenUtilHelper.scaleWidth(16),*/
                    right: AppSizes.sm,
                    /*ScreenUtilHelper.scaleWidth(16),*/
                  ),
                  child: _buildTabBar(context),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.xxl,
                      /*ScreenUtilHelper.scaleWidth(16),*/
                    ),
                    child: _buildTabBarView(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildTabBar(BuildContext context) {
    return BlocBuilder<AttendanceReportBloc, AttendanceReportState>(
      builder: (context, state) {
        if (state is! AttendanceReportLoaded) {
          return const SizedBox.shrink();
        }
        return TabBar(
          onTap: (index) {
            context.read<AttendanceReportBloc>().add(ChangeTab(index));
          },
          indicator: BoxDecoration(
            color: AppColors.secondaryAccentLight,
            borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleRadius(5)),
          ),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          tabs: const <Widget>[
            SizedBox(
              width: 70,
              height: 29,
              child: Center(child: Text('Weekly')),
            ),
            SizedBox(
              width: 70,
              height: 29,
              child: Center(child: Text('Monthly')),
            ),
            SizedBox(
              width: 70,
              height: 29,
              child: Center(child: Text('Date wise')),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTabBarView(BuildContext context) {
    return BlocBuilder<AttendanceReportBloc, AttendanceReportState>(
      builder: (context, state) {
        if (state is AttendanceReportInitial || state is AttendanceReportLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AttendanceReportError) {
          return Center(
            child: Text(
              state.message,
              style: TextStyle(fontSize: ScreenUtilHelper.scaleText(14)),
            ),
          );
        } else if (state is AttendanceReportLoaded) {
          final List<double> presentData = [30, 32, 35, 33, 36];
          final List<double> halfDayData = [2, 1, 0, 2, 1];
          final List<double> lateData = [5, 6, 1, 3, 2];
          final List<double> absentData = [3, 1, 2, 1, 1];
          final double totalStudents = 40;
          final List<String> weeklydays = ['6th', '7th', '8th', '9th', '10th'];
          final List<String> montlydays = ['1st', '2nd', '3rd', '4th', '5th'];

          return TabBarView(
            // Prevent horizontal scrolling by the user
            physics: const NeverScrollableScrollPhysics(),
            children: [
              WeeklyViewScreen(
                presentData: presentData,
                halfDayData: halfDayData,
                lateData: lateData,
                absentData: absentData,
                totalStudents: totalStudents,
                days: weeklydays,
              ),
              MonthlyViewScreen(
                presentData: presentData,
                halfDayData: halfDayData,
                lateData: lateData,
                absentData: absentData,
                totalStudents: totalStudents,
                days: montlydays,
              ),
              const DateWiseViewScreen(),
            ],
          );
        }
        return Container();
      },
    );
  }
}