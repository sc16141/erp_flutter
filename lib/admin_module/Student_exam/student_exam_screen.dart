import 'package:edudibon_flutter_bloc/admin_module/marks_progress_cards/widget/dropdown.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/utils/app_colors.dart';
import '../../core/utils/screen_util_helper.dart';
import 'bloc/student_exam_bloc.dart';

class StudentExamScreen extends StatelessWidget {
  const StudentExamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize the helper here (important!)
    //ScreenUtilHelper.init(context);

    return BlocProvider(
      create: (context) => StudentExamBloc(),
      child: const StudentExamView(),
    );
  }
}

class StudentExamView extends StatelessWidget {
  const StudentExamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(index: 1, title: "Student Exam"),
      body: BlocBuilder<StudentExamBloc, StudentExamState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.xl),
                child: SearchBoxRow(
                  backgroundColor: AppColors.grey.withValues(alpha: .2),
                ),
              ),
              _buildFilterDropdowns(context, state),
              _buildTitleAndPrint(context, state),
              Expanded(
                child: _buildExamTable(
                  context,
                  state,
                ), // No longer need to pass sizes
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterDropdowns(BuildContext context, StudentExamState state) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtilHelper.width(15),
        vertical: ScreenUtilHelper.height(6),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: CustomDropdown(
                  label: "Class",
                  value: state.selectedClass,
                  items: state.classOptions,
                  onChanged:
                      (val) => context.read<StudentExamBloc>().add(
                        ClassSelected(val),
                      ),
                ),
              ),
              // SizedBox(width: ScreenUtilHelper.width(11)),
              Expanded(
                child: CustomDropdown(
                  label: "Section",
                  value: state.selectedSection,
                  items: state.sectionOptions,
                  onChanged:
                      (val) => context.read<StudentExamBloc>().add(
                        SectionSelected(val),
                      ),
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtilHelper.height(9)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: CustomDropdown(
                  label: "Semester",
                  value: state.selectedSemester,
                  items: state.semesterOptions,
                  onChanged:
                      (val) => context.read<StudentExamBloc>().add(
                        SemesterSelected(val),
                      ),
                ),
              ),
              Expanded(
                child: CustomDropdown(
                  label: "Academic year",
                  value: state.selectedAcademicYear,
                  items: state.academicYearOptions,
                  onChanged:
                      (val) => context.read<StudentExamBloc>().add(
                        AcademicYearSelected(val),
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTitleAndPrint(BuildContext context, StudentExamState state) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        ScreenUtilHelper.width(15),
        ScreenUtilHelper.height(18),
        ScreenUtilHelper.width(15),
        ScreenUtilHelper.height(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              state.currentSelectionDisplay,
              style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                color: AppColors.black,
                fontSize: AppSizes.fontSizeLg,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: ScreenUtilHelper.width(8)),
          IconButton(
            icon: Icon(
              Icons.print_outlined,
              color: AppColors.primaryLight,
              size: AppSizes.iconXLg,
            ),
            onPressed: () {},
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  // Define column widths once using the helper
  static final double _srNoWidth = ScreenUtilHelper.width(45);
  static final double _dateWidth = ScreenUtilHelper.width(94);
  static final double _subjectWidth = ScreenUtilHelper.width(131);
  static final double _timingWidth = ScreenUtilHelper.width(94);
  static final double _invigilatorWidth = ScreenUtilHelper.width(131);
  static final double _roomWidth = ScreenUtilHelper.width(75);

  Widget _buildHeaderCell(
    String text, {
    required double width,
    TextAlign alignment = TextAlign.start,
  }) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(6)),
      child: Text(
        text,
        textAlign: alignment,
        style: GoogleFonts.openSans(
          fontWeight: FontWeight.w600,
          fontSize: ScreenUtilHelper.fontSize(12.5),
          color: AppColors.blackHighEmphasis,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildExamTable(BuildContext context, StudentExamState state) {
    if (state.status == DataStatus.loading && state.allExams.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == DataStatus.failure) {
      return Center(
        child: Text('Error: ${state.errorMessage ?? 'Could not load exams'}'),
      );
    }
    if (state.filteredExams.isEmpty && state.status == DataStatus.success) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(20)),
          child: Text(
            'Select filters to view exam schedule.',
            textAlign: TextAlign.center,
            style: GoogleFonts.openSans(
              fontSize: ScreenUtilHelper.fontSize(15),
              color: AppColors.stone,
            ),
          ),
        ),
      );
    }

    final examsToShow = state.filteredExams;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        children: [
          // 🔹 Header Row
          Container(
            color: AppColors.ivory,
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.width(15),
              vertical: ScreenUtilHelper.height(12),
            ),
            child: Row(
              children: [
                _buildHeaderCell(
                  'Sr.No.',
                  width: _srNoWidth,
                  alignment: TextAlign.center,
                ),
                _buildHeaderCell('Exam Date', width: _dateWidth),
                _buildHeaderCell('Subject', width: _subjectWidth),
                _buildHeaderCell('Timing', width: _timingWidth),
                _buildHeaderCell('Invigilator', width: _invigilatorWidth),
                _buildHeaderCell(
                  'Room no.',
                  width: _roomWidth,
                  alignment: TextAlign.end,
                ),
              ],
            ),
          ),

          // 🔹 Data Rows
          SizedBox(
            height: 400, // 👈 give scrollable height
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children:
                    examsToShow.map((exam) {
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.cloud,
                              width: 1.0,
                            ),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtilHelper.width(15),
                          vertical: ScreenUtilHelper.height(14),
                        ),
                        child: Row(
                          children: [
                            _buildDataCell(
                              exam.srNo,
                              width: _srNoWidth,
                              alignment: TextAlign.center,
                            ),
                            _buildDataCell(exam.examDate, width: _dateWidth),
                            _buildDataCell(exam.subject, width: _subjectWidth),
                            _buildDataCell(exam.timing, width: _timingWidth),
                            _buildDataCell(
                              exam.invigilator,
                              width: _invigilatorWidth,
                            ),
                            _buildDataCell(
                              exam.roomNo,
                              width: _roomWidth,
                              alignment: TextAlign.end,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataCell(
    String text, {
    required double width,
    TextAlign alignment = TextAlign.start,
    bool isHeader = false,
  }) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(6)),
      child: Text(
        text,
        textAlign: alignment,
        style: GoogleFonts.openSans(
          fontSize: ScreenUtilHelper.fontSize(12),
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          color: AppColors.blackHighEmphasis,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
