import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../routes/app_routes.dart';
import '../../widgets/custom_elevated_button.dart';
import 'bloc/otp_confirmation_bloc.dart';
import 'bloc/otp_confirmation_state.dart';

class OtpConfirmationScreen extends StatelessWidget {
  const OtpConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocProvider(
        create: (context) => ConfirmationBloc(),
        child: BlocConsumer<ConfirmationBloc, ConfirmationState>(
          listener: (context, state) {
            if (state is ConfirmationSuccess) {
              // context.go(AppRoutes.adminDashboard);
              // context.go(AppRoutes.teacherDashboard);
              // context.go(AppRoutes.studentDashboard);
            } else if (state is ConfirmationFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error)));
            }
          },
          builder: (context, state) {
            if (state is ConfirmationLoading) {
              return Center(child: CircularProgressIndicator());
            }
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'Congratulations',
                      style: AppSizes.instance.textTheme.bodyLarge?.copyWith(
                        fontSize: AppSizes.fontSizeXXL,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Your account is verified',
                      style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                        fontSize: AppSizes.fontSizeXl,
                        color: AppColors.grey,
                      ),
                    ),
                    SizedBox(height: 30),
                    Image.asset('assets/images/checkmark.png', height: 100),
                    SizedBox(height: 50),
                    CustomElevatedButton(
                      buttonText: "Continue as admin",
                      onPressed: () {
                        context.go(AppRoutes.adminDashboard);
                      },
                    ),
                    SizedBox(height: 50),
                    CustomElevatedButton(
                      buttonText: "Continue as teacher",
                      onPressed: () {
                        context.go(AppRoutes.teacherDashboard);
                      },
                    ),
                    SizedBox(height: 50),
                    CustomElevatedButton(
                      buttonText: "Continue as student",
                      onPressed: () {
                        context.go(AppRoutes.studentDashboard);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
