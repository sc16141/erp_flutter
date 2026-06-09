// fees_payment_status_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/utils/screen_util_helper.dart';
import '../bloc/fee_bloc.dart';
import '../bloc/fee_event.dart';
import '../widget/fee_tab_seletor.dart'; // Ensure this import path is correct
import 'overview_tab.dart';
import 'student_fee_tab.dart';


class FeesPaymentStatusScreen extends StatelessWidget {
  const FeesPaymentStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return BlocProvider(
      create: (context) => FeesBloc()..add(FeesLoadInitialData()),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.blackMediumEmphasis),
              onPressed: () => GoRouter.of(context).pop(),
            ),
            title: Text(
              'Fees and Payment Status',
              style: TextStyle(
                color: AppColors.stone,
                fontSize: ScreenUtilHelper.scaleText(AppStyles.size.bodyLarge),
                fontWeight: AppStyles.weight.emphasis,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.notifications_none,
                  color: AppColors.blackMediumEmphasis,
                ),
                onPressed: () {
                  // Handle notification tap
                },
              ),
            ],
            elevation: 0.0,
            bottom: const FeesTabSelector(), // Use the new widget here
          ),
          body: const TabBarView(
            physics: AlwaysScrollableScrollPhysics(), // Allows sliding
            children: [
              OverviewTab(),
              StudentFeeTab(),
            ],
          ),
        ),
      ),
    );
  }
}