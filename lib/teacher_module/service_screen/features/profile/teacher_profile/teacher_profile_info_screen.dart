import 'package:edudibon_flutter_bloc/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../teacher_edit_profile/screens/edit_profile_screen.dart';
import 'bloc/teacher_bloc.dart';
import 'model/teacher_models.dart';

class TeacherProfileInfoScreen extends StatelessWidget {
  const TeacherProfileInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ScreenUtilHelper
    return BlocProvider(
      create: (context) => TeacherBloc()..add(TeacherFetchEvent()),
      child: Scaffold(
        backgroundColor: Color(0xffFFFFFF),
        appBar: AppBar(
          backgroundColor: Color(0xffFFFFFF),
          title: Text(
            "Teacher Profile",
            style: TextStyle(
              color: AppColors.black,
              fontSize: ScreenUtilHelper.fontSize(AppStyles.size.display), // ScreenUtilHelper
              fontWeight: AppStyles.weight.strong,
            ),
          ),
          centerTitle: true,
          // leading: IconButton(
          //   icon: Icon(Icons.arrow_back_ios_new),
          //   onPressed: () {
          //     // GoRouter.of(context).pop();
          //   },
          // ),
          actions: [
            IconButton(
              icon: Icon(Icons.notifications_rounded),
              onPressed: () {
                // Handle notifications
              },
            ),
          ],
        ),
        body: BlocBuilder<TeacherBloc, TeacherState>(
          builder: (context, state) {
            if (state is TeacherInitial || state is TeacherLoadingState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is TeacherLoadedState) {
              return _buildTeacherProfile(context, state.teacherModel);
            } else if (state is TeacherErrorState) {
              return Center(child: Text("Error: ${state.errorMassage}"));
            } else {
              return Center(
                child: Text("Unknown state"),
              ); // Handle unexpected states
            }
          },
        ),
      ),
    );
  }

  Widget _buildTeacherProfile(BuildContext context, TeacherModels teacher) {
    void logout() {
      // Show confirmation dialog before logging out
      showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: const Text('Confirm Logout'),
            content: const Text('Are you sure you want to log out?'),
            actions: <Widget>[
              TextButton(
                child: const Text('Cancel'),
                onPressed: () {
                  GoRouter.of(dialogContext).pop();// Close the dialog
                },
              ),
              TextButton(
                child: Text(
                  'Log Out',
                  style: TextStyle(color: AppColors.errorAccent),
                ),
                onPressed: () {
                  GoRouter.of(dialogContext).pop();
                  context.go(AppRoutes.otpConfirmation);// Close the dialog
                  // Listener in main.dart or wrapper should handle navigation
                },
              ),
            ],
          );
        },
      );
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16)), // ScreenUtilHelper
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: ScreenUtilHelper.width(398), // ScreenUtilHelper
              height: ScreenUtilHelper.height(162), // ScreenUtilHelper
              padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(4)), // ScreenUtilHelper
              decoration: BoxDecoration(
                color: Color(0xffF8F9FE), // Light purple background
                borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(10)), // ScreenUtilHelper
              ),
              child: SizedBox(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: ScreenUtilHelper.width(61.55), // ScreenUtilHelper
                          height: ScreenUtilHelper.height(60), // ScreenUtilHelper
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: CircleAvatar(
                              radius: ScreenUtilHelper.radius(60), // ScreenUtilHelper
                              // backgroundImage: NetworkImage(
                              //   teacher.data.staffImage,
                              // ),
                              backgroundImage: AssetImage('assets/images/prodile_img.png'),
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              teacher.data.name,
                              style: TextStyle(
                                fontSize: ScreenUtilHelper.fontSize(AppStyles.size.body), // ScreenUtilHelper
                                fontWeight: AppStyles.weight.strong,
                              ),
                            ),
                            SizedBox(
                              child: Row(
                                children: [
                                  Text(
                                    "Class: ${teacher.data.classHandling}",
                                    style: TextStyle(
                                      fontSize: ScreenUtilHelper.fontSize(AppStyles.size.small), // ScreenUtilHelper
                                      color: AppColors.primaryMedium,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                    child: _buildVerticalDivider(high: ScreenUtilHelper.height(10)),
                                  ), // ScreenUtilHelper
                                  Text(
                                    "Employee ID: ${teacher.data.employeeId}",
                                    style: TextStyle(
                                      fontSize: ScreenUtilHelper.fontSize(AppStyles.size.small), // ScreenUtilHelper
                                      color: AppColors.primaryMedium,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () => context.go(AppRoutes.teacherEditProfile),
                          icon: Icon(Icons.edit, size: ScreenUtilHelper.scaleAll(16)), // ScreenUtilHelper
                        ),
                      ],
                    ),
                    _buildStatsRow(
                      level: teacher.data.level,
                      totalAttendance: teacher.data.totalAttendance,
                      leavesTaken: teacher.data.leavesTaken,
                    ),
                    SizedBox(height: ScreenUtilHelper.height(24)), // ScreenUtilHelper
                  ],
                ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(16)), // ScreenUtilHelper
            _buildInformation(
              fullName: teacher.data.fullName,
              dateOfBirth: teacher.data.dateOfBirth,
              emailId: teacher.data.emailId,
              mobileNumber: teacher.data.mobileNumber,
              bloodGroup: teacher.data.bloodGroup,
              gender: teacher.data.gender,
              status: teacher.data.status,
              academicYear: teacher.data.academicYear,
              employeeCode: teacher.data.employeeCode,
              dateOfJoining: teacher.data.dateOfJoining,
              staffNumber: teacher.data.staffNumber,
              address: teacher.data.address,
              qualifications: teacher.data.qualifications,
              subjectsTaught: teacher.data.subjectsTaught,
            ),
            SizedBox(height: ScreenUtilHelper.height(16)), // ScreenUtilHelper
            GestureDetector(
              onTap: () {
                logout();
              },
              child: Container(
                height: ScreenUtilHelper.height(30), // ScreenUtilHelper
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(20)), // ScreenUtilHelper
                  border: Border.all(color: AppColors.primaryMedium),
                ),
                child: Center(
                  child: Text(
                    "Logout",
                    style: TextStyle(
                      fontSize: ScreenUtilHelper.fontSize(AppStyles.size.body), // ScreenUtilHelper
                      color: AppColors.primaryMedium,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow({
    required String? level,
    required int? totalAttendance,
    required int? leavesTaken,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatColumn(
          title: "Level",
          value: level ?? "N/A",
        ),
        _buildVerticalDivider(high: ScreenUtilHelper.height(40)), // ScreenUtilHelper
        _buildStatColumn(
          title: "Total attendance",
          value: totalAttendance != null ? "$totalAttendance%" : "N/A",
        ),
        _buildVerticalDivider(high: ScreenUtilHelper.height(40)), // ScreenUtilHelper
        _buildStatColumn(
          title: "Leaves Taken",
          value: leavesTaken != null ? leavesTaken.toString() : "N/A",
        ),
      ],
    );
  }

  Widget _buildStatColumn({required String title, required String value}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(title, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(AppStyles.size.bodySmall), // ScreenUtilHelper
            color: AppColors.primaryMedium)),
        Text(
          value,
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(AppStyles.size.bodySmall), // ScreenUtilHelper
              fontWeight:AppStyles.weight.heading),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider({required double high}) {
    return Container(height: ScreenUtilHelper.height(high), width: 2, color: AppColors.blackDisabled); // ScreenUtilHelper
  }

  Widget _buildInformation({
    required String? fullName,
    required DateTime? dateOfBirth,
    required String? emailId,
    required String? mobileNumber,
    required String? bloodGroup,
    required String? gender,
    required String? status,
    required String? academicYear,
    required String? employeeCode,
    required String? dateOfJoining,
    required String? staffNumber,
    required String? address,
    required List<String>? subjectsTaught,
    required String? qualifications,
  }) {
    final dateFormat = (DateTime dob) => "${dob.day}/${dob.month}/${dob.year}";

    return Padding(
      padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(8.0)), // ScreenUtilHelper
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRowInformation(title: "Full Name", value: fullName),
          _buildRowInformation(title: "Date of Birth", value: dateOfBirth != null ? dateFormat(dateOfBirth) : "N/A"),
          _buildRowInformation(title: "Email ID", value: emailId),
          _buildRowInformation(title: "Mobile Number", value: mobileNumber),
          _buildRowInformation(title: "Blood Group", value: bloodGroup),
          _buildRowInformation(title: "Gender", value: gender),
          _buildRowInformation(title: "Status", value: status),
          _buildRowInformation(title: "Academic Year", value: academicYear),
          _buildRowInformation(title: "Employee Code", value: employeeCode),
          _buildRowInformation(title: "Date of Joining", value: dateOfJoining),
          _buildRowInformation(title: "Staff Number", value: staffNumber),
          _buildRowInformation(title: "Address", value: address),
          _buildRowInformation(title: "Qualifications", value: qualifications),
          _buildRowInformation(title: "Subjects Taught", value: subjectsTaught?.join(', ') ?? "N/A"),
        ],
      ),
    );
  }

  Widget _buildRowInformation({required String title, required String? value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: ScreenUtilHelper.width(100), // ScreenUtilHelper
            child: Text(
              title,
              style: TextStyle(
                color: AppColors.black,
                fontSize: ScreenUtilHelper.fontSize(AppStyles.size.bodySmall), // ScreenUtilHelper
                fontWeight: AppStyles.weight.regular,
              ),
            ),
          ),
          SizedBox(
            width: ScreenUtilHelper.width(20), // ScreenUtilHelper
            height: ScreenUtilHelper.height(19), // ScreenUtilHelper
            child: Text(
              ":",
              style: TextStyle(
                color: AppColors.black,
                fontSize: ScreenUtilHelper.fontSize(AppStyles.size.bodySmall), // ScreenUtilHelper
                fontWeight:AppStyles.weight.regular,
              ),
            ),
          ),
          SizedBox(
            width: ScreenUtilHelper.width(180),
            child: Padding(
              padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(4.0)), // ScreenUtilHelper
              child: Text(
                value ?? "N/A",
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: ScreenUtilHelper.fontSize(AppStyles.size.bodySmall), // ScreenUtilHelper
                  fontWeight: AppStyles.weight.regular,
                ),
                softWrap: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
