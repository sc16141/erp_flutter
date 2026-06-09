import 'package:go_router/go_router.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../core/utils/screen_util_helper.dart';
import '../../../routes/app_routes.dart';
import '../bloc/permission_bloc/permission_bloc.dart';
import '../models/permission.dart';
import '../widgets/notification_badge.dart';
import '../widgets/screen_header.dart';

class NewPermissionScreen extends StatefulWidget {
  const NewPermissionScreen({super.key});

  @override
  State<NewPermissionScreen> createState() => _NewPermissionScreenState();
}

class _NewPermissionScreenState extends State<NewPermissionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  final _detailedReasonController = TextEditingController();
  DateTime? _fromDate;
  TimeOfDay? _fromTime;
  TimeOfDay? _toTime;

  Future<void> _selectFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _fromDate) {
      setState(() {
        _fromDate = picked;
      });
    }
  }

  Future<void> _selectFromTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && picked != _fromTime) {
      setState(() {
        _fromTime = picked;
      });
    }
  }

  Future<void> _selectToTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && picked != _toTime) {
      setState(() {
        _toTime = picked;
      });
    }
  }

  void _applyPermission() {
    if (_formKey.currentState!.validate()) {
      if (_fromDate == null || _fromTime == null || _toTime == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill all date and time fields')),
        );
        return;
      }

      final fromDateTime = DateTime(
        _fromDate!.year,
        _fromDate!.month,
        _fromDate!.day,
        _fromTime!.hour,
        _fromTime!.minute,
      );
      final toDateTime = DateTime(
        _fromDate!.year,
        _fromDate!.month,
        _fromDate!.day,
        _toTime!.hour,
        _toTime!.minute,
      );

      final formattedDateRange =
          '${DateFormat('EEE dd MMM, hh:mma').format(fromDateTime)} - ${DateFormat('hh:mma').format(toDateTime)}';

      final difference = toDateTime.difference(fromDateTime);
      final hours = '${difference.inHours} Hours';

      final newPermission = Permission(
        hours: hours,
        dateRange: formattedDateRange,
        reason: _reasonController.text,
        status: 'Pending',
        statusColor: AppColors.chapterTile2Bg,
        statusIcon: Icons.lock_clock,
        iconColor: AppColors.pending,
      );

      BlocProvider.of<PermissionBloc>(
        context,
      ).add(ApplyPermission(newPermission));
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    _detailedReasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PermissionBloc, PermissionState>(
      listener: (context, state) {
        if (state.isSuccess) {
          context.push(AppRoutes.requestSent);
        }
        if (state.errorMessage.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${state.errorMessage}')),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: const ScreenHeader(title: "New Permission"),
          scrolledUnderElevation: 0,
          backgroundColor: AppColors.white,
          automaticallyImplyLeading: false,
          actions: const [NotificationBadge(count: 3)],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.scaleWidth(16),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Reason Field (Single line)
                  _buildFieldWithLabel(
                    label: "Reason",
                    isRequired: true,
                    child: _buildTextFormField(
                      controller: _reasonController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a reason';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(10)),

                  // From Date Field
                  _buildFieldWithLabel(
                    label: "From Date",
                    isRequired: true,
                    child: _buildDateField(
                      context,
                      value: _fromDate != null
                          ? DateFormat('EEE dd, MMM yyyy').format(_fromDate!)
                          : null,
                      onTap: () => _selectFromDate(context),
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(10)),

                  // From Time Field
                  _buildFieldWithLabel(
                    label: "From Time",
                    isRequired: true,
                    child: _buildTimeField(
                      context,
                      value: _fromTime?.format(context),
                      onTap: () => _selectFromTime(context),
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(10)),

                  // To Time Field
                  _buildFieldWithLabel(
                    label: "To Time",
                    isRequired: true,
                    child: _buildTimeField(
                      context,
                      value: _toTime?.format(context),
                      onTap: () => _selectToTime(context),
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(10)),

                  // Detailed Reason Field (Multi-line)
                  _buildFieldWithLabel(
                    label: "Detailed Reason",
                    isRequired: true,
                    child: _buildTextFormField(
                      controller: _detailedReasonController,
                      maxLines: 4,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter detailed reason';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(20)),

                  // Apply Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: ScreenUtilHelper.scaleWidth(186),
                        height: ScreenUtilHelper.scaleHeight(51),
                        child: ElevatedButton(
                          onPressed: _applyPermission,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryDarkest,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                ScreenUtilHelper.scaleWidth(6),
                              ),
                            ),
                          ),
                          child: Text(
                            "Apply",
                            style: TextStyle(
                              fontSize: AppStyles.size.heading,
                              fontWeight: AppStyles.weight.emphasis,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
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
                fontSize: AppStyles.size.heading,
                fontWeight: AppStyles.weight.regular,
                color: AppColors.blackHighEmphasis,
              ),
            ),
            if (isRequired)
              Text(
                "*",
                style: TextStyle(
                  fontSize: AppStyles.size.heading,
                  fontWeight: AppStyles.weight.regular,
                  color: AppColors.error,
                ),
              ),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.scaleHeight(5)),
        child,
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
          vertical: ScreenUtilHelper.scaleHeight(10),
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: AppStyles.size.medium,
          color: AppColors.graphite,
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildDateField(
      BuildContext context, {
        String? value,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: ScreenUtilHelper.scaleHeight(51),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          border: Border.all(
            color: AppColors.cloud,
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.scaleWidth(16)),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value ?? "Select date",
                  style: TextStyle(
                    fontSize: AppStyles.size.medium,
                    color: value != null
                        ? AppColors.blackHighEmphasis
                        : AppColors.cloud,
                  ),
                ),
              ),
              const Icon(
                Icons.calendar_today,
                color: AppColors.primaryMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeField(
      BuildContext context, {
        String? value,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: ScreenUtilHelper.scaleHeight(51),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleWidth(6)),
          border: Border.all(
            color: AppColors.cloud,
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.scaleWidth(16)),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value ?? "Select time",
                  style: TextStyle(
                    fontSize: AppStyles.size.medium,
                    color: value != null
                        ? AppColors.blackHighEmphasis
                        : AppColors.cloud,
                  ),
                ),
              ),
              const Icon(
                Icons.access_time,
                color: AppColors.primaryMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}