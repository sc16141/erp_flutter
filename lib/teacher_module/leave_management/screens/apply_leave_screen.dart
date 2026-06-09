import 'package:edudibon_flutter_bloc/routes/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/core/utils/screen_util_helper.dart';
import 'package:edudibon_flutter_bloc/teacher_module/leave_management/screens/permission_screen.dart';
import '../bloc/leave_bloc/leave_bloc.dart';
import '../models/leave.dart';
import '../widgets/notification_badge.dart';
import '../widgets/screen_header.dart';

class ApplyLeaveScreen extends StatefulWidget {
  const ApplyLeaveScreen({Key? key}) : super(key: key);

  @override
  State<ApplyLeaveScreen> createState() => _ApplyLeaveScreenState();
}

class _ApplyLeaveScreenState extends State<ApplyLeaveScreen> {
  final _formKey = GlobalKey<FormState>();
  final _leaveTypeController = TextEditingController();
  final _reasonController = TextEditingController();
  DateTime? _fromDate;
  DateTime? _toDate;
  String? _fromDateError;
  String? _toDateError;

  @override
  void dispose() {
    _leaveTypeController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _selectFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _fromDate = picked;
        _fromDateError = null;
      });
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _toDate = picked;
        _toDateError = null;
      });
    }
  }

  void _submitForm() {
    bool isValid = true;
    if (_fromDate == null) {
      setState(() => _fromDateError = 'Please select a start date');
      isValid = false;
    }
    if (_toDate == null) {
      setState(() => _toDateError = 'Please select an end date');
      isValid = false;
    }
    if (_formKey.currentState?.validate() ?? false && isValid) {
      final leave = Leave(
        type: _leaveTypeController.text,
        fromDate: _fromDate!,
        toDate: _toDate!,
        reason: _reasonController.text,
        status: 'Pending',
      );
      context.read<LeaveBloc>().add(ApplyLeave(leave));
      context.push(AppRoutes.requestSent);
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: ScreenHeader(
          title: "Apply Leave",
          onBackPressed: () => GoRouter.of(context).pop(),
        ),
        backgroundColor: AppColors.white,
        automaticallyImplyLeading: false,
        actions: const [NotificationBadge(count: 3)],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(16)),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: ScreenUtilHelper.scaleHeight(15)),
                _buildFieldWithLabel(
                  label: "Leave Type",
                  isRequired: true,
                  child: _buildTextFormField(
                    controller: _leaveTypeController,
                    maxLines: 2, // Set maxLines to 2 to make the box bigger
                    validator: (value) =>
                    (value == null || value.isEmpty) ? 'Please enter leave type' : null,
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.scaleHeight(10)),
                _buildFieldWithLabel(
                  label: "From",
                  isRequired: true,
                  child: _buildDateOrTimeField(
                    context,
                    value: _fromDate != null
                        ? DateFormat('EEE dd, MMM yyyy').format(_fromDate!)
                        : null,
                    onTap: () => _selectFromDate(context),
                    icon: Icons.calendar_today,
                    hintText: "Select date",
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.scaleHeight(10)),
                _buildFieldWithLabel(
                  label: "To",
                  isRequired: true,
                  child: _buildDateOrTimeField(
                    context,
                    value: _toDate != null
                        ? DateFormat('EEE dd, MMM yyyy').format(_toDate!)
                        : null,
                    onTap: () => _selectToDate(context),
                    icon: Icons.calendar_today,
                    hintText: "Select date",
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.scaleHeight(10)),
                _buildFieldWithLabel(
                  label: "Reason",
                  isRequired: true,
                  child: _buildTextFormField(
                    controller: _reasonController,
                    maxLines: 4,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter reason';
                      } else if (value.length < 10) {
                        return 'Reason must be at least 10 characters long';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
                _buildApplyLeaveButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldWithLabel({
    required String label,
    required bool isRequired,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: ScreenUtilHelper.scaleText(AppStyles.size.heading),
                fontWeight: AppStyles.weight.regular,
                color: AppColors.blackHighEmphasis,
              ),
            ),
            if (isRequired)
              Text(
                "*",
                style: TextStyle(
                  fontSize: ScreenUtilHelper.scaleText(AppStyles.size.heading),
                  fontWeight: AppStyles.weight.regular,
                  color: AppColors.error,
                ),
              ),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.scaleHeight(5)),
        child,
        if ((label == "From" && _fromDateError != null) ||
            (label == "To" && _toDateError != null))
          Padding(
            padding: EdgeInsets.only(top: ScreenUtilHelper.scaleHeight(5)),
            child: Text(
              label == "From" ? _fromDateError! : _toDateError!,
              style: TextStyle(
                fontSize: ScreenUtilHelper.scaleText(AppStyles.size.small),
                color: AppColors.error,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    String? hintText,
    int? maxLines,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          borderSide: BorderSide(
            color: AppColors.cloud,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          borderSide: const BorderSide(
            color: AppColors.primaryMedium,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          borderSide: BorderSide(
            color: AppColors.cloud,
            width: 1,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenUtilHelper.scaleWidth(16),
          vertical: ScreenUtilHelper.scaleHeight(maxLines != null ? 10 : 15),
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: ScreenUtilHelper.scaleText(AppStyles.size.medium),
          color: AppColors.graphite,
        ),
      ),
      validator: validator,
      onChanged: (_) => _formKey.currentState?.validate(),
    );
  }

  Widget _buildDateOrTimeField(
      BuildContext context, {
        required String? value,
        required VoidCallback onTap,
        required IconData icon,
        required String hintText,
      }) {
    return TextFormField(
      readOnly: true,
      onTap: onTap,
      controller: TextEditingController(text: value),
      decoration: InputDecoration(
        suffixIcon: Icon(
          icon,
          color: AppColors.primaryMedium,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          borderSide: BorderSide(
            color: AppColors.cloud,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          borderSide: const BorderSide(
            color: AppColors.primaryMedium,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          borderSide: BorderSide(
            color: AppColors.cloud,
            width: 1,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenUtilHelper.scaleWidth(16),
          vertical: ScreenUtilHelper.scaleHeight(10),
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: ScreenUtilHelper.scaleText(AppStyles.size.medium),
          color: AppColors.graphite,
        ),
      ),
      style: TextStyle(
        fontSize: ScreenUtilHelper.scaleText(AppStyles.size.medium),
        color: value != null ? AppColors.blackHighEmphasis : AppColors.graphite,
      ),
    );
  }

  Widget _buildApplyLeaveButton(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: ScreenUtilHelper.scaleWidth(186),
          height: ScreenUtilHelper.scaleHeight(51),
          child: ElevatedButton(
            onPressed: _submitForm,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDarkest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
              ),
            ),
            child: Text(
              "Apply Leave",
              style: TextStyle(
                fontSize: ScreenUtilHelper.scaleText(AppStyles.size.heading),
                fontWeight: AppStyles.weight.emphasis,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Center(
      child: Material(
        child: Container(
          width: ScreenUtilHelper.scaleWidth(320),
          height: ScreenUtilHelper.scaleHeight(320),
          decoration: BoxDecoration(
            color: AppColors.ivory,
            borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(10)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: ScreenUtilHelper.scaleWidth(279),
                height: ScreenUtilHelper.scaleHeight(291),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(8)),
                  border: Border.all(color: Colors.grey[400]!, width: 1),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        icon: const Icon(Icons.cancel_sharp),
                        onPressed: () => context.go(AppRoutes.leaveOverview),
                      ),
                    ),
                    Image.asset(
                      'assets/images/success.png',
                      width: ScreenUtilHelper.scaleWidth(72),
                      height: ScreenUtilHelper.scaleHeight(72),
                    ),
                    SizedBox(height: ScreenUtilHelper.scaleHeight(15)),
                    Text(
                      "Leave Application Submitted",
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.scaleText(AppStyles.size.body),
                        fontWeight: AppStyles.weight.emphasis,
                        color: const Color.fromRGBO(60, 59, 59, 1),
                      ),
                    ),
                    SizedBox(height: ScreenUtilHelper.scaleHeight(15)),
                    Padding(
                      padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(8)),
                      child: Text(
                        "Your leave application has been sent successfully.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.scaleText(AppStyles.size.tiny),
                          color: AppColors.charcoal,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        GoRouter.of(context).pop();
                        _formKey.currentState?.reset();
                        setState(() {
                          _fromDate = null;
                          _toDate = null;
                          _fromDateError = null;
                          _toDateError = null;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(
                          ScreenUtilHelper.scaleWidth(133),
                          ScreenUtilHelper.scaleHeight(33),
                        ),
                        backgroundColor: AppColors.primaryDarkest,
                      ),
                      child: Text(
                        "Create New",
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.scaleText(AppStyles.size.body),
                          fontWeight: AppStyles.weight.emphasis,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}