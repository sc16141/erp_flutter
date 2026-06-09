import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart' show AppStyles;
import 'package:edudibon_flutter_bloc/teacher_module/teacher_attendance/widgets/student_card.dart' show StudentCard;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart'; // ScreenUtilHelper
import 'package:go_router/go_router.dart';

import '../../../widgets/two_row_custom_app_bar.dart';
import '../bloc/update_attendance_bloc/update_attendance_bloc.dart';

class UpdateAttendanceScreen extends StatelessWidget {
  const UpdateAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ScreenUtilHelper

    return BlocProvider(
      create: (context) => UpdateAttendanceBloc()
        ..add(
          LoadStudents(
            selectedClass: 'Class X',
            selectedDate: DateTime(2025, 1, 22),
          ),
        ),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: TwoRowCustomAppBar(pageTitle: "Update Attendance"),
        body: BlocBuilder<UpdateAttendanceBloc, UpdateAttendanceState>(
          builder: (context, state) {
            if (state is UpdateAttendanceInitial || state is UpdateAttendanceLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UpdateAttendanceError) {
              return Center(child: Text(state.message));
            } else if (state is UpdateAttendanceLoaded) {
              return SingleChildScrollView(
                padding: EdgeInsets.only(left:AppSizes.instance.width * 0.01), // ScreenUtilHelper
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppSizes.xl, // ScreenUtilHelper
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            width: AppSizes.instance.width * 0.4,
                      /*ScreenUtilHelper.width(160),*/ // ScreenUtilHelper
                            height: AppSizes.instance.width * 0.1,
                            /*ScreenUtilHelper.height(44),*/ // ScreenUtilHelper
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSizes.instance.width * 0.03,
                              /*ScreenUtilHelper.width(12.0),*/ // ScreenUtilHelper
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.primaryContrast,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppSizes.instance.width * 0.03,
                                /*ScreenUtilHelper.radius(8.0),*/ // ScreenUtilHelper
                              ),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: state.selectedClass,
                                isExpanded: true,
                                icon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.black,
                                ),
                                elevation: 1,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w600,
                                  fontSize: AppSizes.fontSizeXl,
                                  /*ScreenUtilHelper.fontSize(14),*/ // ScreenUtilHelper
                                ),
                                onChanged: (String? newValue) {
                                  context.read<UpdateAttendanceBloc>().add(
                                    SelectClass(newValue!),
                                  );
                                },
                                items: <String>[
                                  'Class X',
                                  'Class XI',
                                  'Class XII',
                                ].map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                          // ScreenUtilHelper

                          InkWell(
                            onTap: () => _selectDate(context, state.selectedDate),
                            child: Padding(
                              padding: EdgeInsets.all(AppSizes.xxl),
                              child: Container(
                                width: AppSizes.instance.width * 0.4,
                                height: AppSizes.instance.width * 0.1,
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSizes.instance.width * 0.03,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.primaryContrast,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.instance.width * 0.03,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _formatDate(state.selectedDate),
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w600,
                                        fontSize: AppSizes.fontSizeXl,
                                      ),
                                    ),
                                    Icon(
                                      Icons.calendar_today_outlined,
                                      color: AppColors.black,
                                      size: AppSizes.instance.width * 0.06,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSizes.instance.height * 0.01), // ScreenUtilHelper
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.instance.width * 0.1,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: AppSizes.instance.height * 0.12,
                        child: GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: const ClampingScrollPhysics(),
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 2.2,
                          children: [
                            _buildActionButton(
                              'Mark\nall Present',
                              AppColors.mintGreen,
                                  () {
                                context.read<UpdateAttendanceBloc>().add(
                                  const BulkUpdateStatus('Present'),
                                );
                              },
                            ),
                            _buildActionButton(
                              'Mark\nall Late Arrival',
                              AppColors.limeGreen,
                                  () {
                                context.read<UpdateAttendanceBloc>().add(
                                  const BulkUpdateStatus('Late'),
                                );
                              },
                            ),
                            _buildActionButton(
                              'Mark\nall Absent',
                              AppColors.paymentLeadingBg,
                                  () {
                                context.read<UpdateAttendanceBloc>().add(
                                  const BulkUpdateStatus('Absent'),
                                );
                              },
                            ),
                            _buildActionButton(
                              'Mark\nall Outdoor',
                              AppColors.secondaryLighter,
                                  () {},
                            ),
                            _buildActionButton(
                              'Mark\nall Half Day',
                              AppColors.secondaryAccentLight,
                                  () {},
                            ),
                            _buildActionButton(
                              'Mark\nall Holiday',
                              AppColors.pendingLight,
                                  () {},
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: AppSizes.instance.height * 0.012), // ScreenUtilHelper
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.instance.width * 0.025,
                      ),
                      child: Column(
                        children: [
                          GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 123 / 75,
                            ),
                            itemCount: state.students.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final student = state.students[index];
                              return StudentCard(student: student);
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSizes.instance.height * 0.02), // ScreenUtilHelper
                  ],
                ),
              );
            }
            return Container();
          },
        ),
        bottomSheet: Container(
          color: AppColors.white,
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.instance.width * 0.05,
            vertical: AppSizes.instance.height * 0.05,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: AppSizes.instance.width * 0.3,
                height: AppSizes.instance.height * 0.06, // ScreenUtilHelper
                child: OutlinedButton(
                  onPressed: ()=>GoRouter.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.tertiaryDarker),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8), // ScreenUtilHelper
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                      fontSize: AppSizes.fontSizeXl,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(width: AppSizes.instance.width * 0.09), // ScreenUtilHelper
              SizedBox(
                width:AppSizes.instance.width * 0.3,
                height: AppSizes.instance.height * 0.06,
                child: ElevatedButton(
                  onPressed: () {
                    debugPrint("upload pressed");
                    //openDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tertiaryDarker,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)), // ScreenUtilHelper
                    ),
                  ),
                  child: Text(
                    'Upload',
                    style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                      fontSize: AppSizes.fontSizeXl,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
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
      context.read<UpdateAttendanceBloc>().add(SelectDate(picked));
    }
  }

  String _formatDate(DateTime date) {
    const monthNames = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
    ];
    return "${date.day} ${monthNames[date.month - 1]} ${date.year}";
  }

  Widget _buildActionButton(String label, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: AppColors.blackHighEmphasis,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5), // ScreenUtilHelper
        ),
        elevation: 0,
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.instance.height * 0.01,
          horizontal: AppSizes.instance.width * 0.015,
        ),
      ),
      child: SizedBox(
        width: AppSizes.instance.width * 0.2,
        height: AppSizes.instance.height * 0.06,
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
              fontSize: AppSizes.fontSizeSm,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
        ),
      ),
    );
  }

  /*Future openDialog(context) => showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      title: Text('Upload Attendance', style: AppSizes.instance.textTheme.titleMedium?.copyWith(
        fontSize: AppSizes.fontSizeXl,
        fontWeight: FontWeight.w700,
        color: AppColors.black,
      )),
      content: Text('Are you sure you want to upload the attendance?', style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
        fontSize: AppSizes.fontSizeXl,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      )),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel', style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
            fontSize: AppSizes.fontSizeXl,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          )),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            // Implement upload logic here
          },
          child: Text('Confirm', style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
            fontSize: AppSizes.fontSizeXl,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          )),
        ),
      ],
  ),
  );*/
}