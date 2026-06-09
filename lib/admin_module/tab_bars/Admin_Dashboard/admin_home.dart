// Your updated dashboard_screen.dart file

import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// ✅ STEP 1: Import the necessary helpers
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/screen_util_helper.dart';
import '../../../widgets/dashboard_card.dart';
import '../data/dashboard_data.dart';
import 'bloc/dashboard_bloc.dart';
import 'bloc/dashboard_event.dart';
import 'bloc/dashboard_state.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize the helper (best practice is in MaterialApp's build method)
    //ScreenUtilHelper.init(context);

    // ❌ STEP 2: Remove old fixed values. All sizing is now done with the helper.
    final double cardAspectRatio =
        0.9; // Aspect ratio is a ratio, so it's fine as is.

    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(index: 0),
        body: BlocListener<DashboardBloc, DashboardState>(
          listener: (context, state) {
            if (state is DashboardNavigating) {
              context.push(state.routeName);
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              // ✅ Use helper for consistent padding
              padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Search Bar Area ---
                  SearchBoxRow(
                    backgroundColor: AppColors.grey.withValues(alpha: 0.2),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(24)),

                  // --- Build Sections and Grids ---
                  ...dashboardSections.map((section) {
                    final List<DashboardItem> items =
                        (section['items'] as List?)?.cast<DashboardItem>() ??
                        [];
                    final String title =
                        section['title'] as String? ?? 'Unnamed Section';

                    if (items.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppSizes.instance.textTheme.bodyMedium
                              ?.copyWith(
                                fontSize: AppSizes.fontSizeXl,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black,
                              ),
                        ),
                        SizedBox(height: ScreenUtilHelper.height(16)),
                        GridView.extent(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          // ✅ Use helper for responsive grid dimensions
                          maxCrossAxisExtent: ScreenUtilHelper.width(150),
                          crossAxisSpacing: ScreenUtilHelper.width(12),
                          mainAxisSpacing: ScreenUtilHelper.height(12),
                          childAspectRatio: cardAspectRatio,
                          children:
                              items.map<Widget>((item) {
                                return DashboardCard(
                                  onTap: () {
                                    if (item.routeName != null &&
                                        item.routeName!.isNotEmpty) {
                                      context.read<DashboardBloc>().add(
                                        CardTapped(item: item),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "'${item.title}' is not yet implemented.",
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  title: item.title,
                                  icon: item.icon,
                                );
                              }).toList(),
                        ),
                        SizedBox(height: ScreenUtilHelper.height(24)),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
