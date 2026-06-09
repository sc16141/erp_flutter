import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../routes/app_routes.dart';
import '../models/complaint_model.dart';

class ComplaintListItem extends StatelessWidget {
  final ComplaintModel complaint;

  const ComplaintListItem({super.key, required this.complaint});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    Color statusColor = AppColors.black;
    switch (complaint.status.toLowerCase()) {
      case 'pending':
        statusColor = AppColors.error;
        break;
      case 'resolved':
        statusColor = AppColors.success;
        break;
      case 'cancelled':
        statusColor = AppColors.warning;
        break;
    }

    return Container(
      margin: EdgeInsets.only(bottom: ScreenUtilHelper.height(12.0)),
      padding: EdgeInsets.all(ScreenUtilHelper.width(8.0)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(ScreenUtilHelper.radius(8.0)),
        ),
        color: AppColors.cardColor.withValues(alpha: .5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: ScreenUtilHelper.width(90),
                child: Text(
                  'Complain ID',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    color: AppColors.black,
                    fontSize: AppSizes.fontSizeSm,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(width: ScreenUtilHelper.width(8)),
              Text(
                complaint.id,
                style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                  color: AppColors.black,
                  fontSize: AppSizes.fontSizeLg,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                complaint.date,
                style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                  color: AppColors.ash,
                  fontSize: AppSizes.fontSizeSm,
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtilHelper.height(4)),
          Row(
            children: [
              SizedBox(
                width: ScreenUtilHelper.width(90),
                child: Text(
                  'Subject',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    color: AppColors.black,
                    fontSize: AppSizes.fontSizeLg,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(width: ScreenUtilHelper.width(8)),
              Text(
                complaint.subject,
                style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                  color: AppColors.black,
                  fontSize: AppSizes.fontSizeLg,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtilHelper.height(4)),
          Row(
            children: [
              SizedBox(
                width: ScreenUtilHelper.width(90),
                child: Text(
                  'Status',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    color: AppColors.black,
                    fontSize: AppSizes.fontSizeLg,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(width: ScreenUtilHelper.width(8)),
              Text(
                complaint.status,
                style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                  color: statusColor,
                  fontSize: AppSizes.fontSizeLg,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtilHelper.height(4)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: ScreenUtilHelper.width(90),
                    child: Text(
                      'Action',
                      style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                        color: AppColors.black,
                        fontSize: AppSizes.fontSizeLg,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(8)),
                  Text(
                    complaint.action,
                    style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                      color: AppColors.black,
                      fontSize: AppSizes.fontSizeLg,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.hostelComplaintForm),
                child: Text(
                  'Take Action',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    color: AppColors.primary2,
                    fontSize: AppSizes.fontSizeLg,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
