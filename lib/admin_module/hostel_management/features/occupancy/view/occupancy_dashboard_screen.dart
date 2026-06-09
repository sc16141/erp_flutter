// filename: occupancy_dashboard_screen.dart

import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// Make sure these import paths are correct for your project
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../routes/app_routes.dart';
import '../bloc/occupancy_bloc.dart';

class OccupancyDashboardScreen extends StatefulWidget {
  const OccupancyDashboardScreen({super.key});

  @override
  State<OccupancyDashboardScreen> createState() =>
      _OccupancyDashboardScreenState();
}

class _OccupancyDashboardScreenState extends State<OccupancyDashboardScreen> {
  // int _selectedBottomNavIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<OccupancyBloc>().add(LoadOccupancyDashboard());
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(index: 3),
      body: BlocBuilder<OccupancyBloc, OccupancyState>(
        builder: (context, state) {
          if (state is OccupancyLoading &&
              state is! OccupancyDashboardLoadSuccess) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is OccupancyError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          if (state is OccupancyDashboardLoadSuccess) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16.0)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildSearchBar(context),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
                  _buildOccupancySection(context, state),
                  SizedBox(height: ScreenUtilHelper.scaleHeight(30)),
                  _buildAttendanceSection(context, state),
                ],
              ),
            );
          }
          return const Center(child: Text('Loading Data...'));
        },
      ),
    );
  }

  Widget buildSearchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: ScreenUtilHelper.scaleHeight(40),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                ScreenUtilHelper.scaleAll(8.0),
              ),
              border: Border.all(color: AppColors.silver, width: 1.0),
            ),
            child: SearchBoxRow(
              backgroundColor: AppColors.grey.withValues(alpha: .2),
            ),
          ),
        ),
        SizedBox(width: ScreenUtilHelper.scaleWidth(8)),
        Container(
          height: ScreenUtilHelper.scaleHeight(40),
          width: ScreenUtilHelper.scaleWidth(40),
          decoration: BoxDecoration(
            color: AppColors.bluishLightBackgroundshilu,
            borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleAll(9)),
          ),
          child: const Icon(
            Icons.filter_list,
            size: 22,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildOccupancySection(
    BuildContext context,
    OccupancyDashboardLoadSuccess state,
  ) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.cardColor.withValues(alpha: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Occupancy',
                style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: AppSizes.fontSizeXl,
                  color: AppColors.black,
                ),
              ),
              ElevatedButton(
                onPressed: () => context.push(AppRoutes.hostelRoomList),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.heading1,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Allocate',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    fontSize: AppSizes.fontSizeSm,
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Text(
            '${state.totalBeds} Bed',
            style: AppSizes.instance.textTheme.bodySmall?.copyWith(
              fontSize: AppSizes.fontSizeLg,
              color: AppColors.black,
            ),
          ),
          SizedBox(height: ScreenUtilHelper.scaleHeight(16)),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: ScreenUtilHelper.scaleWidth(10),
            mainAxisSpacing: ScreenUtilHelper.scaleHeight(10),
            childAspectRatio: 1.8,
            children: [
              _StatCard(
                title: 'Occupied',
                value: state.occupied.toString(),
                color: AppColors.slate,
              ),
              _StatCard(
                title: 'Vacant',
                value: state.vacant.toString(),
                color: AppColors.slate,
              ),
              _StatCard(
                title: 'Inquiry',
                value: state.inquiry.toString(),
                color: AppColors.slate,
              ),
              _StatCard(
                title: 'Pending',
                value: state.pending.toString(),
                color: AppColors.slate,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceSection(
    BuildContext context,
    OccupancyDashboardLoadSuccess state,
  ) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.cardColor.withValues(alpha: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Attendance',
                style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: AppSizes.fontSizeXl,
                  color: AppColors.black,
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryMedium,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed:
                    () => context.push(AppRoutes.hostelAttendanceOverview),
                child: Text(
                  'Overview',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    fontSize: AppSizes.fontSizeSm,
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Text(
            '${state.totalStudents} Students',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: AppSizes.fontSizeLg,
              color: AppColors.black,
            ),
          ),
          SizedBox(height: ScreenUtilHelper.scaleHeight(16)),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: ScreenUtilHelper.scaleWidth(10),
            mainAxisSpacing: ScreenUtilHelper.scaleHeight(10),
            childAspectRatio: 1.8,
            children: [
              _StatCard(
                title: 'Present',
                value: state.present.toString(),
                color: AppColors.slate,
              ),
              _StatCard(
                title: 'Leave',
                value: state.onLeave.toString(),
                color: AppColors.slate,
              ),
              _StatCard(
                title: 'Check In',
                value: state.checkIn.toString(),
                color: AppColors.slate,
              ),
              _StatCard(
                title: 'Check Out',
                value: state.checkOut.toString(),
                color: AppColors.slate,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: AppColors.white,
      elevation: 2,
      shadowColor: AppColors.shadowDefault,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleAll(10)),
      ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(12.0)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              value,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.black,
                fontSize: AppSizes.fontSizeXl,
              ),
            ),
            SizedBox(height: ScreenUtilHelper.scaleHeight(2)),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: AppSizes.fontSizeSm,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
