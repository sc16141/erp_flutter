import 'package:edudibon_flutter_bloc/admin_module/inventory_management/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/utils/app_colors.dart';
import '../../core/utils/app_decorations.dart';
import '../../core/utils/screen_util_helper.dart';  // Add the import for responsiveness

class TransactionStatusScreen extends StatelessWidget {
  const TransactionStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize ScreenUtilHelper
    //ScreenUtilHelper.init(context);

    final transactionData = [
      {
        'name': 'Naveen Naveen',
        'dateTime': DateTime(2024, 3, 11, 13, 40, 8),
        'status': 'Paid',
        'amount': 25000.00,
        'initial': 'N',
        'isHighlighted': false,
      },
      {
        'name': 'Naveen Naveen',
        'dateTime': DateTime(2024, 3, 11, 13, 40, 8),
        'status': 'Paid',
        'amount': 25000.00,
        'initial': 'N',
        'isHighlighted': true,
      },
    ];

    Widget buildTransactionItem({
      required String name,
      required DateTime dateTime,
      required String status,
      required double amount,
      required String initial,
      bool isHighlighted = false,
    }) {
      final currencyFormatter = NumberFormat.currency(
        locale: 'en_IN',
        symbol: '₹',
        decimalDigits: 2,
      );

      final dateTimeFormatter = DateFormat('dd/MM/yyyy HH:mm:ss',);

      return Container(
        margin: EdgeInsets.symmetric(
          horizontal: AppSizes.sm,  // Dynamic horizontal margin
          vertical: AppSizes.sm,   // Dynamic vertical margin
        ),
        decoration: isHighlighted
            ? BoxDecoration(borderRadius: AppDecorations.smallRadius)
            : null,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: AppSizes.sm,   // Dynamic vertical padding
            horizontal: AppSizes.lg // Dynamic horizontal padding
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: ScreenUtilHelper.width(30),  // Dynamic radius
                backgroundColor: AppColors.paymentLeadingBg,
                child: Text(
                  initial,
                  style: AppSizes.instance.textTheme.headlineMedium?.copyWith(
                    color: AppColors.white,
                    fontSize: AppSizes.fontSizeXXL, // Dynamic font size
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: AppSizes.xl), // Dynamic width
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: AppSizes.instance.textTheme.headlineMedium?.copyWith(
                              color: AppColors.black,
                              fontSize: AppSizes.fontSizeXl, // Dynamic font size
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: AppSizes.lg), // Dynamic width
                        Text(
                          currencyFormatter.format(amount),
                          style: AppSizes.instance.textTheme.headlineMedium?.copyWith(
                            color: AppColors.black,
                            fontSize: AppSizes.fontSizeXl, // Dynamic font size
                            fontWeight: FontWeight.w600,
                          ),
                          /*AppStyles.headingLargeEmphasis.copyWith(
                            color: AppColors.black,
                            fontSize: ScreenUtilHelper.fontSize(18), // Dynamic font size
                          ),*/
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtilHelper.height(4)),  // Dynamic height
                    Text(
                      dateTimeFormatter.format(dateTime),
                      style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                        color: AppColors.ash,
                        fontSize: AppSizes.fontSizeLg, // Dynamic font size
                      ),

                    ),
                    SizedBox(height: AppSizes.lg),  // Dynamic height
                    Text(
                      status,
                      style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                        color: AppColors.ash,
                        fontSize: AppSizes.fontSizeLg,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: Padding(
          padding: EdgeInsets.only(left: ScreenUtilHelper.width(16)), // Dynamic left padding
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              final router = GoRouter.of(context);
              if (router.canPop()) {
                router.pop();
              } else {
                router.go('/student'); // or whatever your dashboard route is
              }
            },
          ),
        ),
        title: Text(
          "Transaction Status",
          style: AppSizes.instance.textTheme.titleMedium?.copyWith(
            fontSize: AppSizes.fontSizeXl,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: transactionData.length,
        itemBuilder: (context, index) {
          final item = transactionData[index];
          return Column(
            children: [
              buildTransactionItem(
                name: item['name'] as String,
                dateTime: item['dateTime'] as DateTime,
                status: item['status'] as String,
                amount: item['amount'] as double,
                initial: item['initial'] as String,
                isHighlighted: item['isHighlighted'] as bool,
              ),
              Divider(
                color: AppColors.ash,
                height: AppSizes.dividerHeight,
          /*ScreenUtilHelper.height(4),*/  // Dynamic height
                indent: ScreenUtilHelper.width(16),  // Dynamic indent
                endIndent: ScreenUtilHelper.width(16), // Dynamic endIndent
              ),
            ],
          );
        },
      ),
    );
  }
}
