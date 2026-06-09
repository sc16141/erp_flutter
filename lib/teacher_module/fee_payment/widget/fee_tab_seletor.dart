// fees_tab_selector.dart
import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/screen_util_helper.dart';

class FeesTabSelector extends StatefulWidget implements PreferredSizeWidget {
  const FeesTabSelector({super.key});

  @override
  State<FeesTabSelector> createState() => _FeesTabSelectorState();

  @override
  Size get preferredSize =>
      Size.fromHeight(ScreenUtilHelper.scaleHeight(kToolbarHeight) + ScreenUtilHelper.scaleHeight(20));
}

class _FeesTabSelectorState extends State<FeesTabSelector> {
  late final TabController _tabController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tabController = DefaultTabController.of(context);
    _tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int selectedIndex = _tabController.index;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtilHelper.scaleWidth(16.0),
        vertical: ScreenUtilHelper.scaleHeight(8.0),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtilHelper.scaleWidth(16.0),
        vertical: ScreenUtilHelper.scaleHeight(12.0),
      ),
      height: ScreenUtilHelper.scaleHeight(60.0),
      decoration: BoxDecoration(
        color: AppColors.lavender,
        borderRadius: BorderRadius.circular(
          ScreenUtilHelper.scaleWidth(10.0),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(0);
              },
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  'Overview',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                    color: selectedIndex == 0 ? Colors.blue: AppColors.black,
                  ),
                ),
              ),
            ),
          ),
          VerticalDivider(
            color: AppColors.purple,
            thickness: ScreenUtilHelper.scaleWidth(1.0),
            indent: ScreenUtilHelper.scaleHeight(8.0),
            endIndent: ScreenUtilHelper.scaleHeight(8.0),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(1);
              },
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  'Student Fee',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                    color: selectedIndex == 1 ? Colors.blue : AppColors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}