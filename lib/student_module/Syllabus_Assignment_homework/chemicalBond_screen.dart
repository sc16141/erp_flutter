import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';
import '../../core/utils/screen_util_helper.dart';
import 'custom/chapterDropdown.dart';

class ChemicalBondsDetails extends StatelessWidget {
  const ChemicalBondsDetails({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // Global responsive initialization

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        scrolledUnderElevation: 0,
        elevation: 0, // Removed shadow to match screenshot
        automaticallyImplyLeading: false,

        // === AppBar UPDATE: Logo ko leading mein daala gaya hai ===
        leadingWidth: ScreenUtilHelper.scaleWidth(120),
        leading: Padding(
          padding: EdgeInsets.only(left: ScreenUtilHelper.scaleWidth(16)),
          child: Image.asset(
            'assets/images/edudibon.png',
            fit: BoxFit.contain,
          ),
        ),

        actions: [
          // === AppBar UPDATE: Notification icon ko badge ke saath banaya gaya hai ===
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: Icon(Icons.notifications_none_outlined, size: ScreenUtilHelper.scaleWidth(30), color: AppColors.black),
                onPressed: () {
                  // Handle notification icon tap
                },
              ),
              Container(
                margin: const EdgeInsets.only(top: 10, right: 10),
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Text('3', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          SizedBox(width: ScreenUtilHelper.scaleWidth(10)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(8)),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                  ),
                  SizedBox(width: ScreenUtilHelper.scaleWidth(8)),
                  Text(
                    'Chemical Bond List',
                    style: AppStyles.heading.copyWith(
                      fontSize: ScreenUtilHelper.scaleText(18),
                    ),
                  ),
                ],
              ),
            ),

            // Responsive dropdowns
            ChapterDropdown(
              chapters: ['1.1', '1.2', '1.3', '1.4', '1.5', '1.6'],
              chapterTitle: 'Chapter 1',

            ),
            ChapterDropdown(
              chapters: ['2.1', '2.2', '2.3', '2.4', '2.5', '2.6'],
              chapterTitle: 'Chapter 2',
            ),
            ChapterDropdown(
              chapters: ['3.1', '3.2', '3.3', '3.4', '3.5', '3.6'],
              chapterTitle: 'Chapter 3',
            ),
            ChapterDropdown(
              chapters: ['4.1', '4.2', '4.3', '4.4', '4.5', '4.6'],
              chapterTitle: 'Chapter 4',
            ),
            ChapterDropdown(
              chapters: ['5.1', '5.2', '5.3', '5.4', '5.5', '5.6'],
              chapterTitle: 'Chapter 5',
            ),
            ChapterDropdown(
              chapters: ['6.1', '6.2', '6.3', '6.4', '6.5', '6.6'],
              chapterTitle: 'Chapter 6',
            ),

            SizedBox(height: ScreenUtilHelper.scaleHeight(50)),
            SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
          ],
        ),
      ),
    );
  }
}