import 'package:edudibon_flutter_bloc/widgets/two_row_custom_app_bar.dart' show TwoRowCustomAppBar;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart';
import 'package:edudibon_flutter_bloc/teacher_module/teacher_attendance/bloc/attendance_details_bloc/attendance_details_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/app_sizes.dart';
import '../../../widgets/search_box_row.dart';
import '../widgets/attendance_card.dart';
import '../widgets/donut_chart.dart';

class AttendanceDetails extends StatelessWidget {
  const AttendanceDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AttendanceDetailsBloc()
        ..add(
          LoadAttendanceDetails(
            selectedClass: 'Class X',
            selectedDate: DateTime(2025, 1, 22),
          ),
        ),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: TwoRowCustomAppBar(pageTitle: "Attendance Details"),
        body: BlocBuilder<AttendanceDetailsBloc, AttendanceDetailsState>(
          builder: (context, state) {
            if (state is AttendanceDetailsInitial || state is AttendanceDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is AttendanceDetailsError) {
              return Center(
                child: Text(
                  state.message,
                  style: AppStyles.bodyEmphasis,
                ),
              );
            } else if (state is AttendanceDetailsLoaded) {
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.xxl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: AppSizes.xxl),
                      const SearchBoxRow(), // Replaced the manual search bar with SearchBoxRow
                      SizedBox(height: AppSizes.xxl),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: AppSizes.instance.height * 0.06,
                              padding: EdgeInsets.symmetric(horizontal: AppSizes.xl),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.primaryContrast),
                                borderRadius: BorderRadius.circular(AppSizes.xxl),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: state.selectedClass,
                                  isExpanded: true,
                                  hint: Text(
                                    'Class X',
                                    style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                                      fontSize: AppSizes.fontSizeXl,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.black,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.arrow_drop_down,
                                    color: AppColors.black,
                                  ),
                                  elevation: 1,
                                  style: AppStyles.bodySmall.copyWith(
                                    color: AppColors.black,
                                  ),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      context.read<AttendanceDetailsBloc>().add(
                                        SelectClass(newValue),
                                      );
                                    }
                                  },
                                  items: <String>['Class X', 'Class XI', 'Class XII']
                                      .map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: AppSizes.xxl),
                          Expanded(
                            child: InkWell(
                              onTap: () => _selectDate(context, state.selectedDate),
                              child: Container(
                                height: AppSizes.instance.height * 0.06,
                                padding: EdgeInsets.symmetric(horizontal: AppSizes.xl),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.primaryContrast),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _formatDate(state.selectedDate),
                                      style: AppStyles.bodySmall.copyWith(
                                        color: AppColors.black,
                                      ),
                                    ),
                                    const Icon(
                                      Icons.calendar_today_outlined,
                                      color: AppColors.black,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.instance.height * 0.04),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/images/title.png",
                            fit: BoxFit.fitWidth,
                          ),
                          SizedBox(height: AppSizes.instance.height * 0.02
                            /*ScreenUtilHelper.height(10)*/),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.students.length,
                            itemBuilder: (context, index) {
                              final student = state.students[index];
                              return AttendanceCard(student: student);
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: AppSizes.xxl,/*ScreenUtilHelper.height(8),*/
                                horizontal: AppSizes.xxl/*ScreenUtilHelper.width(16)*/),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: AppSizes.xxl),
                            child: Text(
                              "Attendance Graph",
                              style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                                fontSize: AppSizes.fontSizeXl,
                                fontWeight: FontWeight.w600,
                                color: AppColors.black,
                              ),
                            ),
                          ),
                          SizedBox(height: AppSizes.instance.height * 0.02
                            /*ScreenUtilHelper.height(10)*/),
                          Center(
                            child: Container(
                              color: AppColors.white,
                              child: Column(
                                children: [
                                  SizedBox(height: ScreenUtilHelper.height(20)),
                                  Text(
                                    "Attendance - ${_formatDate(state.selectedDate)}",
                                    style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                                      fontSize: AppSizes.fontSizeLg,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.black,
                                    ),
                                  ),
                                  SizedBox(height: AppSizes.instance.height * 0.02),
                                  const DonutChart(
                                    percentage: 0.7,
                                    centerText: '70%',
                                    label: 'Present',
                                  ),
                                  SizedBox(height: AppSizes.instance.height * 0.03
                                    /*ScreenUtilHelper.height(25)*/),
                                  Image.asset(
                                    "assets/images/PrimaryLegend.png",
                                    width: AppSizes.instance.width * 0.9,
                                    /*ScreenUtilHelper.width(343),*/
                                    height:AppSizes.instance.height * 0.05,
                                    /*ScreenUtilHelper.height(40),*/
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.instance.height * 0.05),
                    ],
                  ),
                ),
              );
            }
            return Container();
          },
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, DateTime initialDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != initialDate) {
      context.read<AttendanceDetailsBloc>().add(SelectDate(picked));
    }
  }

  String _formatDate(DateTime date) {
    const monthNames = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
    ];
    return "${date.day} ${monthNames[date.month - 1]} ${date.year}";
  }
}