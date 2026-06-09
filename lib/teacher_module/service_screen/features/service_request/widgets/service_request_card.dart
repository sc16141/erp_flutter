import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/utils/date_formatter.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../models/service_request.dart';

import '../../common_widgets/status_chip.dart';

class ServiceRequestCard extends StatelessWidget {
  final ServiceRequest request;

  const ServiceRequestCard({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: AppSizes.xxl, // ScreenUtilHelper
        vertical: AppSizes.xxl,   // ScreenUtilHelper
      ),
      elevation: 1,
      color: AppColors.primaryLightest, // Explicitly white background
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(10))), // ScreenUtilHelper

      child: Padding(
        padding: EdgeInsets.all(AppSizes.xxl), // ScreenUtilHelper

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Date, Request ID, Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormatter.formatDateSimple(request.requestDate),
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.fontSize(AppStyles.size.small), // ScreenUtilHelper
                        color: AppColors.black,
                      ),
                    ),
                    SizedBox(height: AppSizes.xl), // ScreenUtilHelper
                    Text(
                      'Request ID   ${request.formattedId}', // Added spacing
                      style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                        fontSize: AppSizes.fontSizeLg,
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                // Status (Using the specific text style from screenshot)
                Padding(
                  padding: EdgeInsets.only(top: ScreenUtilHelper.height(4.0)), // ScreenUtilHelper
// Align text better
                  child: StatusChip(status: request.status),
                ),
              ],
            ),
            SizedBox(height: AppSizes.xxl), // ScreenUtilHelper
            // Details Section
            _buildDetailRow('Product', request.productName ?? 'N/A'),
            _buildDetailRow('Quantity', request.quantity?.toString() ?? 'N/A'),
            _buildDetailRow('Service', request.serviceType ?? 'N/A'),
            _buildDetailRow(
              'Priority',
              request.priority?.name ?? 'N/A',
            ), // Display enum name
            // Comment Section
            SizedBox(height: AppSizes.xxl), // ScreenUtilHelper

            _buildDetailRow('Comment', ''), // Label for comment area
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSizes.xxl), // ScreenUtilHelper
              margin: EdgeInsets.only(top: AppSizes.xxl), // ScreenUtilHelper
              decoration: BoxDecoration(
                color: AppColors.linen.withOpacity(0.5),
                borderRadius: BorderRadius.circular(AppSizes.xxl), // ScreenUtilHelper
                // border: Border.all(color: Colors.grey.shade300),
              ),

              child: Text(
                request.comment.isEmpty
                    ? 'No comment provided.'
                    : request.comment,
                style: TextStyle(
                  fontSize: AppSizes.fontSizeLg, // ScreenUtilHelper
                  color: AppColors.black,
                ),

                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical:AppSizes.lg, // ScreenUtilHelper
      ),
      // Reduced vertical padding
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: ScreenUtilHelper.width(80), // ScreenUtilHelper
            // Fixed width for labels
            child: Text(
              label,
              style:  TextStyle(
                fontSize: AppSizes.fontSizeLg, // ScreenUtilHelper
                color: AppColors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(width: AppSizes.xxl), // ScreenUtilHelper
          // Space between label and value
          Expanded(
            child: Text(
              value,
              style:  TextStyle(
                fontSize: AppSizes.fontSizeLg, // ScreenUtilHelper

                color: AppColors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
