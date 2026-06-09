import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart' show AppStyles;
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OverallPerformancePage extends StatefulWidget {
  const OverallPerformancePage({super.key});

  @override
  State<OverallPerformancePage> createState() => _OverallPerformancePageState();
}

class _OverallPerformancePageState extends State<OverallPerformancePage> {
  final Color below50Color = AppColors.below50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              'assets/images/edudibon.png',
              height: ScreenUtilHelper.scaleHeight(30),
              fit: BoxFit.contain,
            ),
            Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.notifications_none,
                    color: AppColors.ash,
                    size: ScreenUtilHelper.scaleText(30),
                  ),
                  onPressed: () {},
                ),
                Positioned(
                  right: ScreenUtilHelper.scaleWidth(6),
                  top: ScreenUtilHelper.scaleHeight(6),
                  child: Container(
                    width: ScreenUtilHelper.scaleWidth(15),
                    height: ScreenUtilHelper.scaleHeight(15),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        "3",
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.scaleText(AppStyles.size.tiny),
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: AppColors.blackMediumEmphasis,
                    size: ScreenUtilHelper.scaleText(20),
                  ),
                  onPressed: () => GoRouter.of(context).pop(),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  splashRadius: 20,
                ),
                SizedBox(width: ScreenUtilHelper.scaleWidth(8)),
                Text(
                  'Overall Performance',
                  style: TextStyle(
                    fontSize: ScreenUtilHelper.scaleText(AppStyles.size.body),
                    fontWeight: AppStyles.weight.emphasis,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.scaleHeight(30)),
            Center(
              child: Padding(
                padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16)),
                child: Container(
                  width: ScreenUtilHelper.scaleWidth(396),
                  height: ScreenUtilHelper.scaleHeight(525),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleRadius(5)),
                    border: Border.all(color: AppColors.cloud),
                  ),
                  padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          RichText(
                            text: TextSpan(
                              text: 'Class ',
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodySmall),
                                fontFamily: 'Arial',
                              ),
                              children: [
                                TextSpan(
                                  text: 'X A',
                                  style: TextStyle(
                                    color: AppColors.primaryContrast,
                                    fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodySmall),
                                    fontWeight: AppStyles.weight.emphasis,
                                    fontFamily: 'Arial',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: ScreenUtilHelper.scaleWidth(30)),
                          RichText(
                            text: TextSpan(
                              text: 'Year ',
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodySmall),
                                fontFamily: 'Arial',
                              ),
                              children: [
                                TextSpan(
                                  text: '2025',
                                  style: TextStyle(
                                    color: AppColors.primaryContrast,
                                    fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodySmall),
                                    fontWeight: AppStyles.weight.heading,
                                    fontFamily: 'Arial',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ScreenUtilHelper.scaleHeight(35)),
                      Center(
                        child: Text(
                          'Overall Performance Graph',
                          style: TextStyle(
                            fontWeight: AppStyles.weight.emphasis,
                            color: AppColors.black,
                            fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodySmall),
                          ),
                        ),
                      ),
                      SizedBox(height: ScreenUtilHelper.scaleHeight(25)),
                      Expanded(
                        child: BarChart(
                          BarChartData(
                            alignment: BarChartAlignment.spaceAround,
                            maxY: 105,
                            barTouchData: BarTouchData(enabled: false),
                            titlesData: FlTitlesData(
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: ScreenUtilHelper.scaleHeight(30),
                                  getTitlesWidget: (value, meta) {
                                    final labels = ['1st', '2nd', '3rd', '4th'];
                                    final index = value.toInt();
                                    if (index >= 0 && index < labels.length) {
                                      return Padding(
                                        padding: EdgeInsets.only(top: ScreenUtilHelper.scaleHeight(8.0)),
                                        child: Text(
                                          labels[index],
                                          style: TextStyle(
                                            fontSize: ScreenUtilHelper.scaleText(AppStyles.size.small),
                                            color: AppColors.blackMediumEmphasis,
                                            fontFamily: 'Arial',
                                          ),
                                        ),
                                      );
                                    }
                                    return const Text('');
                                  },
                                ),
                                axisNameWidget: Padding(
                                  padding: EdgeInsets.only(top: ScreenUtilHelper.scaleHeight(10.0)),
                                  child: Text(
                                    "All Terms",
                                    style: TextStyle(
                                      fontSize: ScreenUtilHelper.scaleText(AppStyles.size.small),
                                      fontWeight: AppStyles.weight.emphasis,
                                      fontFamily: 'Arial',
                                    ),
                                  ),
                                ),
                                axisNameSize: ScreenUtilHelper.scaleHeight(25),
                              ),
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  interval: 20,
                                  reservedSize: ScreenUtilHelper.scaleWidth(35),
                                  getTitlesWidget: (value, meta) {
                                    if (value > 100 || value < 0) {
                                      return const SizedBox.shrink();
                                    }
                                    return Padding(
                                      padding: EdgeInsets.only(right: ScreenUtilHelper.scaleWidth(4.0)),
                                      child: Text(
                                        value.toInt().toString(),
                                        style: TextStyle(
                                          fontSize: ScreenUtilHelper.scaleText(AppStyles.size.small),
                                          color: AppColors.blackMediumEmphasis,
                                          fontFamily: 'Arial',
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    );
                                  },
                                ),
                                axisNameWidget: Text(
                                  "Total Student",
                                  style: TextStyle(
                                    fontSize: ScreenUtilHelper.scaleText(AppStyles.size.small),
                                    fontWeight: AppStyles.weight.emphasis,
                                    fontFamily: 'Arial',
                                  ),
                                ),
                                axisNameSize: ScreenUtilHelper.scaleHeight(20),
                              ),
                              rightTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              topTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                            ),
                            gridData: FlGridData(
                              show: true,
                              drawVerticalLine: false,
                              getDrawingHorizontalLine: (value) {
                                return const FlLine(
                                  color: AppColors.ash,
                                  strokeWidth: 0.8,
                                );
                              },
                              checkToShowHorizontalLine: (value) => value % 20 == 0,
                            ),
                            borderData: FlBorderData(
                              show: true,
                              border: Border(
                                bottom: BorderSide(
                                  color: AppColors.silver,
                                  width: 1,
                                ),
                              ),
                            ),
                            barGroups: _buildBarGroups(),
                          ),
                        ),
                      ),
                      SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
                      _buildLegend(),
                      SizedBox(height: ScreenUtilHelper.scaleHeight(10)),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
            Padding(
              padding: EdgeInsets.only(right: ScreenUtilHelper.scaleWidth(16.0)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "download",
                    style: TextStyle(
                      fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodySmall),
                      fontWeight: AppStyles.weight.emphasis,
                    ),
                  ),
                  SizedBox(width: ScreenUtilHelper.scaleWidth(15)),
                  Icon(
                    Icons.download,
                    size: ScreenUtilHelper.scaleText(18),
                    color: AppColors.primaryBright,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<BarChartGroupData> _buildBarGroups() {
    List<List<double>> data = [
      [8, 16, 8, 68],
      [5, 18, 4, 73],
      [7, 6, 2, 85],
      [6, 4, 6, 84],
    ];

    return List.generate(data.length, (index) {
      final bars = data[index];
      final cumulative = List<double>.filled(bars.length, 0);
      for (int i = 0; i < bars.length; i++) {
        cumulative[i] = bars[i] + (i == 0 ? 0 : cumulative[i - 1]);
      }

      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: cumulative.last,
            width: 22,
            borderRadius: BorderRadius.zero,
            rodStackItems: [
              BarChartRodStackItem(0, cumulative[0], AppColors.error),
              BarChartRodStackItem(cumulative[0], cumulative[1], below50Color),
              BarChartRodStackItem(cumulative[1], cumulative[2], AppColors.pending),
              BarChartRodStackItem(cumulative[2], cumulative[3], AppColors.successAccent),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildLegend() {
    final items = [
      {'color': AppColors.successAccent, 'label': '+75%'},
      {'color': AppColors.pending, 'label': 'below 60%'},
      {'color': below50Color, 'label': 'below 50%'},
      {'color': AppColors.error, 'label': 'Fail'},
    ];

    return Wrap(
      spacing: ScreenUtilHelper.scaleWidth(8), // Horizontal spacing
      runSpacing: ScreenUtilHelper.scaleHeight(8), // Vertical spacing
      alignment: WrapAlignment.center,
      children: items.map((item) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: ScreenUtilHelper.scaleWidth(12),
              height: ScreenUtilHelper.scaleHeight(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleRadius(10)),
                color: item['color'] as Color,
              ),
            ),
            SizedBox(width: ScreenUtilHelper.scaleWidth(6)),
            Text(
              item['label'] as String,
              style: TextStyle(fontSize: ScreenUtilHelper.scaleText(AppStyles.size.small)),
            ),
          ],
        );
      }).toList(),
    );
  }
}