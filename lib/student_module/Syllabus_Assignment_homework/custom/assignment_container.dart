import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_decorations.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/screen_util_helper.dart';
import '../../../routes/app_routes.dart';
import '../submit_screen.dart';


class AssignmentContainer extends StatelessWidget {
  final String title;
  final String issueDate;
  final String description;
  final String lastDate;

  const AssignmentContainer({super.key,
    required this.title,
    required this.issueDate,
    required this.description,
    required this.lastDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppSizes.lg),
      padding: EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: AppDecorations.normalRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Issued on $issueDate',
            style: AppSizes.instance.textTheme.bodySmall?.copyWith(color: AppColors.black),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppSizes.instance.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                /*AppStyles.heading,*/
              ),
            ],
          ),
          SizedBox(height: AppSizes.instance.height * 0.01),
            /*ScreenUtilHelper.scaleHeight(6.0)*/
          Text(description,
          style: AppSizes.instance.textTheme.bodyMedium?.copyWith(color: AppColors.black)),
          SizedBox(height: AppSizes.instance.height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Last Date: $lastDate'),
              OutlinedButton(
                onPressed: ()=>context.push(AppRoutes.submitHomeWork),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.instance.width * 0.04,
                    vertical: AppSizes.instance.height * 0.008,
                  ),
                  side: BorderSide(color: AppColors.black, width: AppSizes.instance.width * 0.002),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
                child: Text(
                  'Submit',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(color: AppColors.black),
                  /*TextStyle(fontSize: AppStyles.size.tiny),*/
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}