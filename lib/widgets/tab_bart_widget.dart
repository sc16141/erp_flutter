// filename: custom_tab_bar.dart

import 'package:flutter/material.dart';

class CustomTabBarForAll extends StatelessWidget {
  final int selectedIndex;
  final List<String> options;
  final Function(int) onTabSelected;
  final double? tabHeight; // optional
  final double? tabWidth; // optional

  const CustomTabBarForAll({
    super.key,
    required this.selectedIndex,
    required this.options,
    required this.onTabSelected,
    this.tabHeight, // optional
    this.tabWidth, // optional
  });

  @override
  Widget build(BuildContext context) {
    // Colors (replace with your AppColors if needed)
    const Color primaryDark = Color(0xFF1A237E); // selected text color
    const Color textLight = Color(0xFF757575); // unselected text color
    const Color lightPurple = Color(0xFFDCDAF4); // tab bar background

    List<Widget> tabItems = [];

    for (int i = 0; i < options.length; i++) {
      bool isSelected = i == selectedIndex;

      tabItems.add(
        Container(
          height: tabHeight ?? 40, // use default 40 if not provided
          width: tabWidth, // width null = adaptive to content
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: GestureDetector(
            onTap: () => onTabSelected(i),
            child: Center(
              child: Text(
                options[i],
                style: TextStyle(
                  color: isSelected ? primaryDark : textLight,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ),
        ),
      );

      // Divider between tabs
      if (i < options.length - 1) {
        tabItems.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              '|',
              style: TextStyle(color: primaryDark, fontSize: 20),
            ),
          ),
        );
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      decoration: BoxDecoration(
        color: lightPurple,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: tabItems,
      ),
    );
  }
}
