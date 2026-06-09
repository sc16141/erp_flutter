import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

import '../../core/utils/screen_util_helper.dart';
import 'custom/homework_container.dart';

class HomeworkScreen extends StatelessWidget {
  const HomeworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure ScreenUtilHelper is initialized
    //ScreenUtilHelper.init(context);

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.instance.width * 0.02,
            vertical: AppSizes.instance.height * 0.01,
          ),
          child: Row(
            children: [
              _buildFilterContainer(
                Icon(Icons.filter_alt_rounded,
                    color: AppColors.slate, size: AppSizes.instance.width * 0.06),
              ),
              SizedBox(width: ScreenUtilHelper.scaleWidth(8)),
              _buildFilterContainer(Row(
                children: [
                  Text(
                    'Subject',
                    style: AppSizes.instance.textTheme.bodySmall?.copyWith(color: AppColors.black, fontSize: AppSizes.fontSizeLg),
                    /*TextStyle(
                      color: AppColors.slate,
                      fontSize: ScreenUtilHelper.scaleText(14),
                    ),*/
                  ),
                  Icon(Icons.keyboard_arrow_down,
                      color: AppColors.slate, size: AppSizes.instance.width * 0.045),
                ],
              )),
              SizedBox(width: AppSizes.instance.width * 0.02),
                /*ScreenUtilHelper.scaleWidth(8)*/
              _buildFilterContainer(Row(
                children: [
                  Text(
                    'Class',
                    style: AppSizes.instance.textTheme.bodySmall?.copyWith(color: AppColors.black, fontSize: AppSizes.fontSizeLg),
                  ),
                  Icon(Icons.keyboard_arrow_down,
                      color: AppColors.slate, size: AppSizes.instance.width * 0.045),
                ],
              )),
              SizedBox(width: AppSizes.instance.width * 0.02),
                /*ScreenUtilHelper.scaleWidth(8)*/
              _buildFilterContainer(Row(
                children: [
                  Text(
                    'Date',
                    style: AppSizes.instance.textTheme.bodySmall?.copyWith(color: AppColors.black, fontSize: AppSizes.fontSizeLg),
                  ),
                  Icon(Icons.keyboard_arrow_down,
                      color: AppColors.slate, size: AppSizes.instance.width * 0.045),
                ],
              )),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.instance.width * 0.02,
    /*ScreenUtilHelper.scaleWidth(8),*/
              vertical: AppSizes.instance.height * 0.01,
            ),
            children: [
              HomeworkContainer(
                title: 'Subject title',
                description: 'Description of the homework',
              ),
              HomeworkContainer(
                title: 'Subject title',
                description: 'Description of the homework.',
              ),
              HomeworkContainer(
                title: 'Subject title',
                description: 'Description of the homework',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterContainer(Widget child) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.instance.width * 0.03,
        /*ScreenUtilHelper.scaleWidth(12),*/
        vertical: AppSizes.instance.height * 0.008,
        /*ScreenUtilHelper.scaleHeight(8),*/
      ),
      decoration: BoxDecoration(
        color: AppColors.parchment,
        borderRadius: BorderRadius.circular(
          AppSizes.instance.width * 0.02,),
      ),
      child: child,
    );
  }
}
