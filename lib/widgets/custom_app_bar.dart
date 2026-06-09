import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/utils/app_colors.dart';
import '../core/utils/app_sizes.dart';
import '../routes/app_routes.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  final int index;
  final String? title;
  final void Function()? onMorePressed;
  final Widget? widget;
  const CustomAppBar({
    super.key,
    required this.index,
    this.title,
    this.onMorePressed,
    this.widget,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    switch (widget.index) {
      case 0:
        return AppBar(
          automaticallyImplyLeading: false,
          titleSpacing: 0.0,
          title: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.instance.width * 0.045,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/edudibon_logo.png',
                  height: AppSizes.instance.height * 0.035,
                ),
                const Spacer(),
                Stack(
                  children: [
                    Positioned(
                      right: 4,
                      top: 5,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.error,
                        ),
                        child: Text(
                          "1",
                          style: AppSizes.instance.textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: AppSizes.fontSizeSm,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.notifications_none_outlined,
                        color: AppColors.black,
                      ),
                      onPressed: () => context.push(AppRoutes.notifications),
                    ),
                  ],
                ),
              ],
            ),
          ),
          backgroundColor: AppColors.white,
          scrolledUnderElevation: 0,
        );

      case 1:
        return AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, size: AppSizes.iconXLg),
            onPressed: () => GoRouter.of(context).pop(),
          ),
          title: Text(widget.title ?? ""),
          actions: [
            Stack(
              children: [
                Positioned(
                  right: 4,
                  top: 5,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.error,
                    ),
                    child: Text(
                      "1",
                      style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                        color: AppColors.white,
                        fontSize: AppSizes.fontSizeSm,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.notifications_none_outlined,
                    color: AppColors.black,
                  ),
                  onPressed: () => context.push(AppRoutes.notifications),
                ),
              ],
            ),
            SizedBox(width: AppSizes.iconXLg),
          ],
          centerTitle: true,
        );

      case 2:
        return AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, size: AppSizes.iconXLg),
            onPressed: () => GoRouter.of(context).pop(),
          ),
          title: Text(widget.title ?? ""),
          actions: [
            Stack(
              children: [
                Positioned(
                  right: 4,
                  top: 5,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.error,
                    ),
                    child: Text(
                      "1",
                      style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                        color: AppColors.white,
                        fontSize: AppSizes.fontSizeSm,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.notifications_none_outlined,
                    color: AppColors.black,
                  ),
                  onPressed: () => context.push(AppRoutes.notifications),
                ),
              ],
            ),
            widget.widget ?? SizedBox.shrink(),
            //IconButton(onPressed: widget.onMorePressed, icon: Icon(Icons.more_vert, size: AppSizes.iconXLg),),
            SizedBox(width: AppSizes.iconXLg),
          ],
          centerTitle: true,
        );
      case 3:
        return AppBar(
          automaticallyImplyLeading: true,
          titleSpacing: 0.0,
          title: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.instance.width * 0.045,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/edudibon_logo.png',
                  height: AppSizes.instance.height * 0.035,
                ),
                const Spacer(),
                Stack(
                  children: [
                    Positioned(
                      right: 4,
                      top: 5,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.error,
                        ),
                        child: Text(
                          "1",
                          style: AppSizes.instance.textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: AppSizes.fontSizeSm,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.notifications_none_outlined,
                        color: AppColors.black,
                      ),
                      onPressed: () => context.push(AppRoutes.notifications),
                    ),
                  ],
                ),
              ],
            ),
          ),
          backgroundColor: AppColors.white,
          scrolledUnderElevation: 0,
        );
      default:
        return AppBar(
          automaticallyImplyLeading: false,
          titleSpacing: 0.0,
          title: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.instance.width * 0.045,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/edudibon_logo.png',
                  height: AppSizes.instance.height * 0.035,
                ),
                const Spacer(),
                Stack(
                  children: [
                    Positioned(
                      right: 4,
                      top: 5,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.error,
                        ),
                        child: Text(
                          "1",
                          style: AppSizes.instance.textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: AppSizes.fontSizeSm,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.notifications_none_outlined,
                        color: AppColors.black,
                      ),
                      onPressed: () => context.push(AppRoutes.notifications),
                    ),
                  ],
                ),
              ],
            ),
          ),
          backgroundColor: AppColors.white,
          scrolledUnderElevation: 0,
        );
    }
  }
}
