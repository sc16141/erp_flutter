import 'package:flutter/material.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart';
import '../widgets/attendance_graph.dart';

class MonthlyViewScreen extends StatelessWidget {
  final List<double> presentData;
  final List<double> halfDayData;
  final List<double> lateData;
  final List<double> absentData;
  final double totalStudents;
  final List<String> days;

  const MonthlyViewScreen({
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
        children: [
          SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDropdownContainer('Class XA'),
              _buildDropdownContainer('July 25'),
            ],
          ),
          SizedBox(height: ScreenUtilHelper.scaleHeight(50)),
          Padding(
            padding: EdgeInsets.only(left: ScreenUtilHelper.scaleWidth(40)),
            child: Row(
              children: [
                Text(
                  "July 25",
                  style: TextStyle(
                    fontSize: ScreenUtilHelper.scaleText(12),
                    fontWeight: FontWeight.w400,
                    color: AppColors.primaryContrast,
                  ),
                ),
                SizedBox(width: ScreenUtilHelper.scaleWidth(60)),
                Icon(
                  Icons.picture_as_pdf,
                  size: ScreenUtilHelper.scaleText(18),
                  color: AppColors.stone,
                ),
                SizedBox(width: ScreenUtilHelper.scaleWidth(70)),
                Icon(
                  Icons.download,
                  size: ScreenUtilHelper.scaleText(18),
                  color: AppColors.primaryBright,
                ),
                SizedBox(width: ScreenUtilHelper.scaleWidth(70)),
                Icon(
                  Icons.share_rounded,
                  size: ScreenUtilHelper.scaleText(18),
                  color: AppColors.primaryBright,
                ),
              ],
            ),
          ),
          Divider(
            height: ScreenUtilHelper.scaleHeight(10),
            thickness: 1,
            color: AppColors.primaryContrast,
            indent: ScreenUtilHelper.scaleWidth(20),
            endIndent: ScreenUtilHelper.scaleWidth(190),
          ),
          SizedBox(height: ScreenUtilHelper.scaleHeight(50)),
          AttendanceGraph(
            presentData: presentData,
            halfDayData: halfDayData,
            lateData: lateData,
            absentData: absentData,
            totalStudents: totalStudents,
            days: days,
            title: 'Monthly Attendance- July 25',
            xAxisTitle: 'No. of week',
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownContainer(String text) {
    return Container(
      width: ScreenUtilHelper.scaleWidth(124),
      height: ScreenUtilHelper.scaleHeight(44),
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtilHelper.scaleWidth(12),
        vertical: ScreenUtilHelper.scaleHeight(10),
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primaryContrast),
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodySmall),
              fontWeight: AppStyles.weight.emphasis,
              color: AppColors.black,
            ),
          ),
          Icon(Icons.arrow_drop_down, color: AppColors.slate),
        ],
      ),
    );
  }
}