import 'package:flutter/material.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart';
import '../../../core/utils/app_sizes.dart';
import '../widgets/attendance_graph.dart';

class WeeklyViewScreen extends StatelessWidget {
  final List<double> presentData;
  final List<double> halfDayData;
  final List<double> lateData;
  final List<double> absentData;
  final double totalStudents;
  final List<String> days;

  const WeeklyViewScreen({
    Key? key,
    required this.presentData,
    required this.halfDayData,
    required this.lateData,
    required this.absentData,
    required this.totalStudents,
    required this.days,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSizes.lg
            /*ScreenUtilHelper.scaleHeight(20)*/),
          _buildDateRangeSelector(),
          SizedBox(height: AppSizes.lg
            /*ScreenUtilHelper.scaleHeight(20)*/),
          _buildClassSelector(),
          SizedBox(height: AppSizes.xxl
            /*ScreenUtilHelper.scaleHeight(25)*/),
          _buildAttendanceTableSection(),
          SizedBox(height: AppSizes.xxl
            /*ScreenUtilHelper.scaleHeight(20)*/),
          _buildDownloadShareRow(),
          SizedBox(height: AppSizes.xxl
            /*ScreenUtilHelper.scaleHeight(30)*/),
          AttendanceGraph(
            presentData: presentData,
            halfDayData: halfDayData,
            lateData: lateData,
            absentData: absentData,
            totalStudents: totalStudents,
            days: days,
            title: 'Weekly Attendance- 6th to 13th Jan 25',
            xAxisTitle: 'Days in week',
          ),
          SizedBox(height: AppSizes.xxl
            /*ScreenUtilHelper.scaleHeight(20)*/),
        ],
      ),
    );
  }

  Widget _buildDateRangeSelector() {
    return Row(
      children: [
        Expanded(child: _buildDateInput('From', '6-01-25')),
        SizedBox(width: AppSizes.xxl
        ),
        Expanded(child: _buildDateInput('To', '13-01-25')),
      ],
    );
  }

  Widget _buildDateInput(String label, String date) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.small.copyWith(color: AppColors.black),
        ),
        SizedBox(height: AppSizes.xxl
          /*ScreenUtilHelper.scaleHeight(5)*/),
        Container(
          height: AppSizes.instance.height * 0.05,
          padding: EdgeInsets.symmetric(horizontal: AppSizes.xxl
            /*ScreenUtilHelper.scaleWidth(12)*/),
          decoration: BoxDecoration(
            border: Border.fromBorderSide(BorderSide(color: AppColors.primaryContrast)),
            borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleRadius(8)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: AppStyles.bodySmall.copyWith(color: AppColors.black),
              ),
              const Icon(Icons.calendar_today_outlined, color: AppColors.blackMediumEmphasis, size: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildClassSelector() {
    return Container(
      width: ScreenUtilHelper.scaleWidth(124),
      height: ScreenUtilHelper.scaleHeight(44),
      padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.scaleWidth(12)),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primaryContrast),
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Class XA',
            style: AppStyles.bodySmallEmphasis.copyWith(color: AppColors.black),
          ),
          Icon(Icons.arrow_drop_down, color: AppColors.slate),
        ],
      ),
    );
  }

  Widget _buildAttendanceTableSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: ScreenUtilHelper.scaleWidth(361),
          height: ScreenUtilHelper.scaleHeight(16),
          child: Image.asset("assets/images/title.png", fit: BoxFit.contain),
        ),
        SizedBox(height: ScreenUtilHelper.scaleHeight(10)),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.blackMediumEmphasis),
            borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleRadius(6)),
          ),
          child: Table(
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(2),
              3: FlexColumnWidth(1),
              4: FlexColumnWidth(1),
              5: FlexColumnWidth(1),
              6: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: AppColors.parchment),
                children: [
                  _buildTableCell('Date'),
                  _buildTableCell('Total Students'),
                  _buildTableCell('Present'),
                  _buildTableCell('Half'),
                  _buildTableCell('Late'),
                  _buildTableCell('Absent'),
                  _buildTableCell('View'),
                ],
              ),
              ...List.generate(5, (index) {
                return TableRow(
                  children: [
                    _buildTableCell('13th Jan'),
                    _buildTableCell('40'),
                    _buildTableCell('30'),
                    _buildTableCell('0'),
                    _buildTableCell('5'),
                    _buildTableCell('5'),
                    _buildTableCell('View'),
                  ],
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTableCell(String text) {
    return Padding(
      padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(6)),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppStyles.bodySmall,
      ),
    );
  }

  Widget _buildDownloadShareRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildIconWithText(Icons.picture_as_pdf, 'PDF'),
        _buildIconWithText(Icons.download, 'Download'),
        _buildIconWithText(Icons.share, 'Share'),
      ],
    );
  }

  Widget _buildIconWithText(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: ScreenUtilHelper.scaleText(18), color: AppColors.primaryBright),
        SizedBox(height: ScreenUtilHelper.scaleHeight(4)),
        Text(text, style: AppStyles.bodySmall),
      ],
    );
  }
}