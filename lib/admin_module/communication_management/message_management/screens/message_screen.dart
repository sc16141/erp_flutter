// filename: message_screen_schedule.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/screen_util_helper.dart';
import '../../../../widgets/tab_bart_widget.dart';
import '../bloc/message_bloc.dart';
import '../widgets/schedule_tab_widget.dart';
import '../widgets/sms_tab_widget.dart';

class MessageScreenSchedule extends StatefulWidget {
  const MessageScreenSchedule({super.key});

  @override
  State<MessageScreenSchedule> createState() => _MessageScreenScheduleState();
}

class _MessageScreenScheduleState extends State<MessageScreenSchedule>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.index = _selectedIndex;

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _selectedIndex = _tabController.index;
        });
        print("Switched to tab index: ${_tabController.index}");
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return BlocProvider(
      create: (context) => MessageBloc(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            // Top Row with back button and custom tab bar
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(16),
                vertical: ScreenUtilHelper.height(30),
              ),
              child: Row(
                children: [
                  // Back button
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.black,
                      size: ScreenUtilHelper.width(20),
                    ),
                    onPressed: () => GoRouter.of(context).pop(),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(16)),

                  // Adjusted Custom TabBar wrapped in Flexible
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        width: ScreenUtilHelper.width(260),
                        child: CustomTabBarForAll(
                          selectedIndex: _selectedIndex,
                          options: const ["SMS", "Schedule Message"],
                          tabHeight: ScreenUtilHelper.scaleHeight(36),
                          tabWidth: null, // optional, lets it auto-size
                          onTabSelected: (index) {
                            setState(() {
                              _selectedIndex = index;
                              _tabController.animateTo(index);
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Divider
            const Divider(
              color: AppColors.blackDivider,
              height: 1,
              thickness: 1,
            ),

            // TabBarView
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  SmsTabWidget(),
                  ScheduleTabWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}