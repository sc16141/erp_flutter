// filename: timetable_tab_bar.dart

import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';
import '../../core/utils/screen_util_helper.dart';

class TimetableTabBar extends StatelessWidget {
  final int selectedIndex;
  final List<String> options;
  final Function(int) onTabSelected;

  const TimetableTabBar({
    super.key,
    required this.selectedIndex,
    required this.options,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtilHelper.width(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.parchment, width: 1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: List.generate(options.length, (index) {
            final isSelected = selectedIndex == index;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTabSelected(index),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  color: isSelected
                      ? AppColors.bluishLightBackgroundshilu
                      : AppColors.white,
                  child: Center(
                    child: Text(
                      options[index],
                      maxLines: 1, // ✅ keep in one line
                      overflow: TextOverflow.ellipsis, // ✅ truncate if needed
                      style: TextStyle(
                        fontSize: 13, // ✅ smaller text
                        fontWeight: AppStyles.weight.emphasis,
                        color: isSelected
                            ? AppColors.primaryDark
                            : AppColors.black,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
