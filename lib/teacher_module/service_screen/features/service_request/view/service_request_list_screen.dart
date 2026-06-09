import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../routes/app_routes.dart';
import '../bloc/service_request_list_cubit.dart';
import '../widgets/service_request_card.dart';

class ServiceRequestListScreen extends StatefulWidget {
  const ServiceRequestListScreen({super.key});

  @override
  State<ServiceRequestListScreen> createState() =>
      _ServiceRequestListScreenState();
}

class _ServiceRequestListScreenState extends State<ServiceRequestListScreen> {
  final TextEditingController _searchController = TextEditingController();
  late ServiceRequestListCubit _listCubit; // To access cubit easily

  @override
  void initState() {
    super.initState();
    _listCubit = ServiceRequestListCubit()..fetchRequests(); // Create and fetch
    // Listen to search text changes
    _searchController.addListener(() {
      _listCubit.searchRequests(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _listCubit.close(); // Close the cubit when the screen is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    // Use BlocProvider.value if passing the cubit down, otherwise create it here
    return BlocProvider.value(
      value: _listCubit,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar(index: 3),
        body: Column(
          children: [
            // Search Bar Area
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.xxl, vertical: AppSizes.xxl),
              child: SearchBoxRow(),
            ),
            // "Service Request" Title/Button (Optional - Adjust UI as needed)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.fontSizeXXL, // ScreenUtilHelper
                vertical: AppSizes.xxl, // ScreenUtilHelper
              ),

              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.xxl,
                    vertical: AppSizes.xxl,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cardColor.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    textAlign: TextAlign.center,
                    "Service Request",
                    style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                      fontSize: AppSizes.fontSizeXXL,
                      color: AppColors.primary2,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
            // ScreenUtilHelper
            // List Area
            Expanded(
              child: BlocBuilder<
                ServiceRequestListCubit,
                ServiceRequestListState
              >(
                builder: (context, state) {
                  if (state is ServiceRequestListLoading) {
                    // Show loading only on initial load
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ServiceRequestListLoaded) {
                    if (state.requests.isEmpty) {
                      return Center(
                        child: Text(
                          state.searchTerm == null || state.searchTerm!.isEmpty
                              ? 'No service requests found.'
                              : 'No results found for "${state.searchTerm}".',
                        ),
                      );
                    }
                    return RefreshIndicator(
                      // Add pull-to-refresh
                      onRefresh: () async {
                        await _listCubit.fetchRequests();
                      },
                      child: ListView.builder(
                        padding: EdgeInsets.only(
                          bottom: ScreenUtilHelper.height(80), // ScreenUtilHelper
                        ),
                        // Space for FAB
                        itemCount: state.requests.length,
                        itemBuilder: (context, index) {
                          return ServiceRequestCard(
                            request: state.requests[index],
                          );
                        },
                      ),
                    );
                  } else if (state is ServiceRequestListError) {
                    return Center(child: Text(state.message));
                  } else {
                    return const Center(
                      child: Text('Loading requests...'),
                    ); // Initial or unexpected state
                  }
                },
              ),
            ),
          ],
        ),
        // Create Button
        floatingActionButton: FloatingActionButton.extended(
          onPressed: ()=>context.push(AppRoutes.serviceRequest),
          backgroundColor: AppColors.primaryDarkest,
          icon: const Icon(Icons.add, color: AppColors.white),
          label: Text(
            'Create',
            style: TextStyle(color: AppColors.white, fontWeight:AppStyles.weight.heading),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(10)), // ScreenUtilHelper

          ),
        ),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.endFloat, // Standard position
      ),
    );
  }

  // Placeholder for filter dialog - implement similar to ticket list filter
  // void _showFilterDialog(BuildContext context, ServiceRequestListCubit cubit) {
  //    showModalBottomSheet(...)
  // }
}
