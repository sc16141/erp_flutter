import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../bloc/fee_payment_bloc.dart';
import '../models/financial_item_model.dart';
import '../widgets/fee_payment_widgets.dart';

class FeePaymentscreen extends StatelessWidget {
  const FeePaymentscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FeePaymentBloc()..add(FeePaymentInitialEvent()),
      child: const _FeePaymentscreenView(),
    );
  }
}

class _FeePaymentscreenView extends StatelessWidget {
  const _FeePaymentscreenView();

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: CustomAppBar(index: 3),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(16),
                vertical: ScreenUtilHelper.height(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: SizedBox(
                      height: ScreenUtilHelper.height(40),
                      child: SearchBoxRow(),
                    ),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(8)),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: ScreenUtilHelper.height(38),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          ScreenUtilHelper.radius(9),
                        ),
                        border: Border.all(
                          color: AppColors.accentLight,
                          width: ScreenUtilHelper.width(1.0),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RotatedBox(
                            quarterTurns: 1,
                            child: Icon(
                              Icons.tune,
                              size: ScreenUtilHelper.scaleAll(20),
                              color: AppColors.secondaryContrast,
                            ),
                          ),
                          SizedBox(width: ScreenUtilHelper.width(5)),
                          Icon(
                            Icons.sort,
                            size: ScreenUtilHelper.scaleAll(20),
                            color: AppColors.secondaryContrast,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(16.0),
                vertical: ScreenUtilHelper.height(10.0),
              ),
              child: Column(
                children: [
                  SizedBox(height: ScreenUtilHelper.height(10)),
                  FinancialSection(
                    title: "Students Fees",
                    totalAmount: "4,45,789",
                    items: [
                      FinancialItemData("8,45,789", "Advance"),
                      FinancialItemData("6,23,734", "Pending"),
                      FinancialItemData("1,45,789", "Caution Money"),
                      FinancialItemData("65,234", "Penalty Charges"),
                    ],
                  ),
                  SizedBox(height: ScreenUtilHelper.height(20)),
                  FinancialSection(
                    title: "Management Payments",
                    totalAmount: "4,45,789",
                    items: [
                      FinancialItemData("1,45,789", "Staff Payment"),
                      FinancialItemData("45,789", "Services"),
                      FinancialItemData("5,789", "Emergency"),
                      FinancialItemData("1789", "Miscellaneous"),
                    ],
                  ),
                  SizedBox(height: ScreenUtilHelper.height(20)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
