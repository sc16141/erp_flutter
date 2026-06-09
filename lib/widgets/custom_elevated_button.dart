import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/utils/app_colors.dart';
import '../core/utils/app_sizes.dart';
import '../routes/app_routes.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.onPressed,
    this.buttonText,
    this.child,
  });
  final void Function()? onPressed;
  final String? buttonText;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () => context.go(AppRoutes.login),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.heading1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(double.infinity, 55),
      ),
      child:
          child ??
          Text(
            buttonText ?? "Let's Get Started",
            style: AppSizes.instance.textTheme.bodySmall?.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              height: 1.5,
              fontSize: AppSizes.fontSizeXl,
            ),
          ),
    );
  }
}
