import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/app_decorations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';
import '../../routes/app_routes.dart';
import 'bloc/bus_tracking1_bloc.dart';
import 'bloc/bus_tracking1_event.dart';
import 'bloc/bus_tracking1_state.dart';
import 'live_bus_tracking_screen.dart';
import '../../core/utils/screen_util_helper.dart'; // Make sure this import is correct

class BusTrackingScreen extends StatelessWidget {
  const BusTrackingScreen({super.key});

  final List<String> _busRoutes = const [
    'Bus route No 1',
    'Bus route No 2',
    'Bus route No 3',
    'Bus route No 4',
    'Bus route No 5',
    'Bus route No 6',
  ];

  @override
  Widget build(BuildContext context) {
    // Initialize screen util
    ScreenUtilHelper.init(context);

    final statusBarHeight = MediaQuery.of(context).padding.top;

    final headingFontSize = ScreenUtilHelper.fontSize(16);
    final titleFontSize = ScreenUtilHelper.fontSize(18);
    final iconSize = ScreenUtilHelper.width(24);
    final verticalSpace = ScreenUtilHelper.height(16);
    final horizontalPadding = ScreenUtilHelper.width(16);

    return BlocProvider(
      create: (context) => BusTracking1Bloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.white,
          elevation: 0.5,
          titleSpacing: 0, // Removes default extra padding
          title: Row(
            children: [
              const SizedBox(width: 16), // Left padding
              Image.asset(
                'assets/images/edudibon.png',
                height: 30,
              ),
              const Spacer(),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: Icon(Icons.notifications_none, color: Colors.black, size: 30),
                    onPressed: () {},
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: const Text(
                        '3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8), // Right padding
            ],
          ),
        ),

        body: BlocBuilder<BusTracking1Bloc, BusTracking1State>(
          builder: (context, state) {
            String selectedBusNumber = 'Select Bus Number';
            bool isDropdownVisible = false;

            if (state is SelectedBusNumberChanged) {
              selectedBusNumber = state.selectedBusNumber;
            }
            if (state is BusNumberSelectionVisible) {
              isDropdownVisible = true;
            }
            if (state is BusNumberSelectionHidden) {
              isDropdownVisible = false;
            }

            return Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: verticalSpace,
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => context.pop(),
                            child: Icon(Icons.arrow_back_ios_new, size: iconSize),
                          ),
                          SizedBox(width: ScreenUtilHelper.width(8)),
                          Text(
                            'Bus Tracking',
                            style: AppSizes.instance.textTheme.headlineMedium?.copyWith(
                              fontSize: titleFontSize,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackHighEmphasis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      child: GestureDetector(
                        onTap: () {
                          context.read<BusTracking1Bloc>().add(ToggleBusNumberSelection());
                        },
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: ScreenUtilHelper.width(12),
                            vertical: ScreenUtilHelper.height(12),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.ivory,
                            borderRadius: AppDecorations.normalRadius,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                selectedBusNumber,
                                style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                                  fontSize: headingFontSize,
                                  color: selectedBusNumber == 'Select Bus Number'
                                      ? AppColors.blackHighEmphasis
                                      : AppColors.blackHighEmphasis,
                                ),
                              ),
                              Icon(Icons.keyboard_arrow_down,
                                  color: AppColors.primaryMedium, size: iconSize),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                if (isDropdownVisible)
                  Positioned(
                    top: ScreenUtilHelper.height(140),
                    left: horizontalPadding,
                    right: horizontalPadding,
                    child: Material(
                      elevation: 2,
                      color: const Color(0xFFEDECF8),
                      borderRadius: AppDecorations.normalRadius,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: _busRoutes.map((route) {
                          return InkWell(
                            onTap: () {
                              context.read<BusTracking1Bloc>().add(SelectBusNumber(route));
                              context.push(AppRoutes.liveRoute,extra: route);
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: ScreenUtilHelper.width(12),
                                vertical: ScreenUtilHelper.height(8),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    route,
                                    style: TextStyle(
                                      fontSize: headingFontSize,
                                      color: AppColors.blackMediumEmphasis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
