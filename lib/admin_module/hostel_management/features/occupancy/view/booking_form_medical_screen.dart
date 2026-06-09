import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_sizes.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../routes/app_routes.dart';
import '../bloc/occupancy_bloc.dart';

class BookingFormMedicalScreen extends StatefulWidget {
  final String roomId;
  final String studentName;
  const BookingFormMedicalScreen({
    super.key,
    required this.roomId,
    required this.studentName,
  });

  @override
  State<BookingFormMedicalScreen> createState() =>
      _BookingFormMedicalScreenState();
}

class _BookingFormMedicalScreenState extends State<BookingFormMedicalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _medicalConditionsController = TextEditingController(text: "NA");
  final _allergiesController = TextEditingController(text: "NA");
  final _studentNameController = TextEditingController(text: "Mayuri Shah");
  final _phobiasController = TextEditingController(text: "NA");
  final _familyDoctorNumberController = TextEditingController(
    text: "+91 98446 64759",
  );
  final _anythingElseController = TextEditingController();

  bool _agreedToConditions = false;

  @override
  void dispose() {
    _medicalConditionsController.dispose();
    _allergiesController.dispose();
    _phobiasController.dispose();
    _familyDoctorNumberController.dispose();
    _anythingElseController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (!_agreedToConditions) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('You must agree to the conditions.')),
        );
        return;
      }
      _formKey.currentState!.save();
      showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: Text(
              'Are you sure?',
              style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                fontSize: AppSizes.fontSizeXXL,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
            content: Text(
              'Do you want to confirm this booking?',
              style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                fontSize: AppSizes.fontSizeXl,
                color: AppColors.ash,
              ),
            ),
            actions: <Widget>[
              TextButton(
                child: Text(
                  'No',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    fontSize: AppSizes.fontSizeLg,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onPressed: () => GoRouter.of(dialogContext).pop(),
              ),
              ElevatedButton(
                child: Text(
                  'Yes',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    fontSize: AppSizes.fontSizeLg,
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onPressed: () {
                  GoRouter.of(dialogContext).pop();
                  context.read<OccupancyBloc>().add(
                    ConfirmBooking(
                      roomId: widget.roomId,
                      studentId: "someStudentIdFromInquiry",
                    ),
                  );
                  context.go(
                    AppRoutes.hostelBookingConfirm,
                    extra: widget.roomId,
                  );
                },
              ),
            ],
          );
        },
      );
    }
  }

  Color _getBedColor(BedStatus status, bool isSelected) {
    switch (status) {
      case BedStatus.vacant:
        return AppColors.cloud;
      case BedStatus.occupied:
        return AppColors.success.withValues(alpha: 0.5);
      case BedStatus.pending:
        return AppColors.pendingAlt.withValues(alpha: 0.5);
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: CustomAppBar(index: 3),
      body: BlocListener<OccupancyBloc, OccupancyState>(
        listener: (context, state) {
          if (state is BookingConfirmedSuccess) {
            context.go(AppRoutes.hostelSeatConfirmed);
          } else if (state is OccupancyError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(16)),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
                _buildSectionHeader('Medical History', 'Booking Form'),
                SizedBox(height: ScreenUtilHelper.scaleHeight(16)),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.xxl,
                    vertical: AppSizes.xxl,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cardColor.withValues(alpha: .5),
                    borderRadius: BorderRadius.circular(
                      ScreenUtilHelper.radius(8),
                    ),
                    border: Border.all(color: AppColors.silver),
                  ),
                  child: Column(
                    children: [
                      _buildTextFormField(
                        controller: _medicalConditionsController,
                        label: 'Do you have any medical Conditions *',
                      ),
                      _buildTextFormField(
                        controller: _allergiesController,
                        label: 'Do you have any kinds of allergies',
                      ),
                      _buildTextFormField(
                        controller: _phobiasController,
                        label: 'Do you have any kind of phobias?',
                      ),
                      _buildTextFormField(
                        controller: _familyDoctorNumberController,
                        label: 'Family Doctor\'s Number *',
                        keyboardType: TextInputType.phone,
                      ),
                      _buildTextFormField(
                        controller: _anythingElseController,
                        label: 'Anything else to know *',
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.scaleHeight(24)),
                _buildTermsAndConditions(context),
                Row(
                  children: [
                    Checkbox(
                      value: _agreedToConditions,
                      onChanged:
                          (bool? value) => setState(
                            () => _agreedToConditions = value ?? false,
                          ),
                    ),
                    Expanded(
                      child: Text(
                        'I Agree to all the conditions.',
                        style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                          fontSize: AppSizes.fontSizeLg,
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtilHelper.scaleHeight(30)),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.pop(),
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(
                            0,
                            ScreenUtilHelper.scaleHeight(50),
                          ),
                        ),
                        child: Text(
                          'Later',
                          style: AppSizes.instance.textTheme.bodySmall
                              ?.copyWith(
                                fontSize: AppSizes.fontSizeLg,
                                color: AppColors.black,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                    ),
                    SizedBox(width: ScreenUtilHelper.scaleWidth(16)),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(
                            0,
                            ScreenUtilHelper.scaleHeight(50),
                          ),
                        ),
                        child: Text(
                          'Confirm',
                          style: AppSizes.instance.textTheme.bodySmall
                              ?.copyWith(
                                fontSize: AppSizes.fontSizeLg,
                                color: AppColors.white,
                                fontWeight: FontWeight.w500,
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
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            vertical: AppSizes.xxl,
            horizontal: AppSizes.xxl,
          ),

          decoration: BoxDecoration(
            color: AppColors.cardColor,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(AppSizes.xxl),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Single Occupancy',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.fontSizeLg,
                    ),
                  ),
                  Text(
                    'Room 1',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.fontSizeXXL,
                    ),
                  ),
                  SizedBox(height: AppSizes.fontSizeXXL),
                  Text('Select bed', style: theme.textTheme.titleMedium),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(8)),
                  Row(
                    children: List.generate(3, (index) {
                      final bedStatus = BedStatus.pending;
                      bool isSelectedForInquiry =
                          BedStatus == BedStatus.pending;
                      // (bedStatus == BedStatus.pending ||
                      //     bedStatus == BedStatus.vacant) &&
                      // state.selectedBed == bedStatus;

                      return GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 25,
                          height: 45,
                          margin: EdgeInsets.only(
                            right: ScreenUtilHelper.scaleWidth(8),
                          ),
                          decoration: BoxDecoration(
                            color: _getBedColor(
                              bedStatus,
                              isSelectedForInquiry,
                            ),
                            borderRadius: BorderRadius.circular(
                              ScreenUtilHelper.scaleAll(4),
                            ),
                            border:
                                isSelectedForInquiry
                                    ? Border.all(
                                      color: theme.primaryColor,
                                      width: 2,
                                    )
                                    : null,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
              Column(
                children: [
                  CircleAvatar(
                    radius: ScreenUtilHelper.radius(50),
                    backgroundColor: AppColors.parchment,
                    child: Stack(
                      children: [
                        if (_studentNameController.text == "Mayuri Shah")
                          ClipOval(
                            child: Image.asset(
                              'assets/images/av4.png',
                              fit: BoxFit.cover,
                              width: ScreenUtilHelper.width(100),
                              height: ScreenUtilHelper.height(100),
                            ),
                          ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: ScreenUtilHelper.radius(18),
                            backgroundColor: theme.primaryColor,
                            child: IconButton(
                              icon: Icon(
                                Icons.camera_alt,
                                size: ScreenUtilHelper.scaleAll(18),
                                color: AppColors.white,
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(4)),
                  Text(
                    "Upload Photo",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.fontSizeXl,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: ScreenUtilHelper.height(16.0),
        top: ScreenUtilHelper.height(8.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.fontSizeXl,
            ),
          ),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.fontSizeLg,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(8.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: AppSizes.fontSizeLg,
              color: AppColors.black,
            ),
          ),
          SizedBox(height: ScreenUtilHelper.height(4)),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: AppSizes.fontSizeLg,
              color: AppColors.ash,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(12),
                vertical: ScreenUtilHelper.height(12),
              ),
            ),
            validator:
                validator ??
                (value) {
                  if (label.endsWith('*') && (value == null || value.isEmpty)) {
                    return 'This field is required';
                  }
                  return null;
                },
          ),
        ],
      ),
    );
  }

  Widget _buildTermsAndConditions(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(12)),
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleRadius(8)),
      ),
      child: Text(
        "I, hereby undertake to abide by all the rules and regulations of hostel, maintain discipline, and respect hostel property. I understand that any violation may result in disciplinary action, including suspension or expulsion*",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          height: 1.5,
          fontSize: AppSizes.fontSizeLg,
        ),
      ),
    );
  }
}
