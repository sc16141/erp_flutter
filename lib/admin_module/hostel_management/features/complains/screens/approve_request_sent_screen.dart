import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';

class ApproveRequestSentScreen extends StatelessWidget {
  const ApproveRequestSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: CustomAppBar(index: 3),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: ScreenUtilHelper.width(100),
              height: ScreenUtilHelper.height(100),
              child: Image.asset(
                'assets/images/approved.png',
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Text(
              "Action Taken",
              style: TextStyle(
                fontSize: ScreenUtilHelper.fontSize(24),
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
