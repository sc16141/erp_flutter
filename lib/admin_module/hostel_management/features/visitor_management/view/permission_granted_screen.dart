import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../routes/app_routes.dart';

class PermissionGrantedScreen extends StatelessWidget {
  const PermissionGrantedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(index: 3),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              color: AppColors.tertiaryAccentDark,
              size: ScreenUtilHelper.scaleAll(100),
            ),
            SizedBox(height: ScreenUtilHelper.height(24)),
            Text(
              'Permission Granted',
              style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                fontSize: AppSizes.fontSizeXXL,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(8)),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Generate Entry Pass: Not Implemented'),
                  ),
                );
              },
              child: Text(
                'Entry Pass',
                style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                  color: AppColors.primary1,
                  fontSize: AppSizes.fontSizeXl,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(40)),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.hostelVisitorManagement),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(50),
                  vertical: ScreenUtilHelper.height(15),
                ),
              ),
              child: Text(
                'Done',
                style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                  fontSize: AppSizes.fontSizeXl,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
