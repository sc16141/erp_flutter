// screens/master_data_screen.dart
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/app_colors.dart';
import '../../core/utils/screen_util_helper.dart';
import '../../routes/app_routes.dart';
import 'bloc/master_data_bloc.dart';

class MasterDataScreen extends StatelessWidget {
  const MasterDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MasterDataBloc(),
      child: const MasterDataView(),
    );
  }
}

class MasterDataView extends StatelessWidget {
  const MasterDataView({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(index: 0),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildHeader(context),
              SizedBox(height: ScreenUtilHelper.height(24)),
              Image.asset(
                'assets/images/master_data.png',
                height: ScreenUtilHelper.height(240),
                fit: BoxFit.contain,
                errorBuilder:
                    (context, error, stackTrace) => Icon(
                      Icons.image_not_supported,
                      size: AppSizes.instance.width * 0.065,
                      color: AppColors.ash,
                    ),
              ),
              SizedBox(height: ScreenUtilHelper.height(24)),
              CustomElevatedButton(
                onPressed: () {
                  context.push(AppRoutes.studentStaffDetails);
                },
                buttonText: "Student Staff Details",
              ),
              SizedBox(height: ScreenUtilHelper.height(20)),
              CustomElevatedButton(
                onPressed: () {
                  context.push(AppRoutes.masterDataDetails);
                },
                buttonText: "Admission Dashboard",
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: ScreenUtilHelper.height(12)),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              size: AppSizes.iconXLg,
              color: AppColors.blackHighEmphasis,
            ),
            onPressed: () => GoRouter.of(context).pop(),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            splashRadius: 20,
          ),
          SizedBox(width: ScreenUtilHelper.width(8)),
          Text(
            'Master Data',
            style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
              fontSize: AppSizes.fontSizeXl,
              fontWeight: FontWeight.bold,
              color: AppColors.blackHighEmphasis,
            ),
          ),
        ],
      ),
    );
  }
} // End MasterDataView
