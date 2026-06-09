import 'package:flutter/material.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart';
import '../widgets/donut_chart.dart';

class DateWiseViewScreen extends StatelessWidget {
  const DateWiseViewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
          Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: ScreenUtilHelper.scaleWidth(25)),
                child: Container(
                  width: ScreenUtilHelper.scaleWidth(124),
                  height: ScreenUtilHelper.scaleHeight(44),
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.scaleWidth(12),
                    vertical: ScreenUtilHelper.scaleHeight(10),
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryContrast),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Class XA',
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.scaleText(14),
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, color: AppColors.slate),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: EdgeInsets.only(right: ScreenUtilHelper.scaleWidth(16)),
                child: Row(
                  children: [
                    Icon(Icons.picture_as_pdf, size: ScreenUtilHelper.scaleWidth(18), color: AppColors.stone),
                    SizedBox(width: ScreenUtilHelper.scaleWidth(25)),
                    Text(
                      "July 25",
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.scaleText(12),
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryContrast,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Divider(
            height: 0,
            thickness: 1,
            color: AppColors.primaryContrast,
            indent: ScreenUtilHelper.scaleWidth(170),
            endIndent: ScreenUtilHelper.scaleWidth(50),
          ),
          SizedBox(height: ScreenUtilHelper.scaleHeight(30)),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.blackMediumEmphasis),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: ScreenUtilHelper.scaleHeight(15),
                    horizontal: ScreenUtilHelper.scaleWidth(10),
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.secondaryAccentLight,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6),
                      topRight: Radius.circular(6),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Class  XA              Date 13-01-25',
                      style: TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                Table(
                  columnWidths: const {
                    0: FlexColumnWidth(1.5),
                    1: FlexColumnWidth(2),
                    2: FlexColumnWidth(5),
                    3: FlexColumnWidth(3),
            },
                  children: [
                    TableRow(
                      decoration: BoxDecoration(color: AppColors.parchment),
                      children: [
                        _buildTableCell('Sr.No.'),
                        _buildTableCell('ID'),
                        _buildTableCell('Name'),
                        _buildTableCell('Attendance'),
                      ],
                    ),
                    ...List.generate(7, (index) {
                      return TableRow(
                        children: [
                          _buildTableCell('${index + 1}'),
                          _buildTableCell('01234'),
                          _buildTableCell('Priya A'),
                          _buildTableCell('P'),
                        ],
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenUtilHelper.scaleHeight(10)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.scaleWidth(16)),
            child: Row(
              children: [
                Text(
                  'Download',
                  style: TextStyle(
                    fontSize: ScreenUtilHelper.scaleText(14),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.file_download_outlined, color: AppColors.primaryDarker),
                  onPressed: () {},
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.share_outlined, color: AppColors.primaryDarker),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Center(
            child: Text(
              "Attendance Graph",
              style: TextStyle(
                fontSize: ScreenUtilHelper.scaleText(12),
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
            ),
          ),
          SizedBox(height: ScreenUtilHelper.scaleHeight(15)),
          Center(
            child: Container(
              padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(10)),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.blackMediumEmphasis),
                borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleRadius(6)),
                color: AppColors.white,
              ),
              child: Column(
                children: [
                  SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
                  Text(
                    "Date Wise Attendance -13-01-25",
                    style: TextStyle(
                      fontSize: ScreenUtilHelper.scaleText(16),
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(35)),
                  const DonutChart(
                    percentage: 0.7,
                    centerText: '70%',
                    label: 'Present',
                  ),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(25)),
                  Image.asset(
                    "assets/images/PrimaryLegend.png",
                    width: ScreenUtilHelper.scaleWidth(343),
                    height: ScreenUtilHelper.scaleHeight(40),
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableCell(String text) {
    return Padding(
      padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(6)),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}