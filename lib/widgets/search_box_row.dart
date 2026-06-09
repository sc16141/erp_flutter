import 'package:flutter/material.dart';

import '../core/utils/app_colors.dart';
import '../core/utils/screen_util_helper.dart';

class SearchBoxRow extends StatelessWidget {
  const SearchBoxRow({super.key, this.backgroundColor});
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: backgroundColor ?? Colors.transparent),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: TextStyle(fontSize: ScreenUtilHelper.scaleText(14)),
              decoration: const InputDecoration(
                suffixIcon: Icon(Icons.mic, color: AppColors.ash),
                prefixIcon: Icon(Icons.search, color: AppColors.ash),
                hintText: "Search",
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
