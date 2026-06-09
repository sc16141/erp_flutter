import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../bloc/complains_bloc/complains_bloc.dart';
import '../widgets/staff_tab_content.dart';
import '../widgets/student_tab_content.dart';

class ComplainsScreen extends StatelessWidget {
  const ComplainsScreen({super.key});

  Widget _buildTabItem(BuildContext context, String title, int index) {
    final complainsBloc = BlocProvider.of<ComplainsBloc>(context);
    final isActive = complainsBloc.state.selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          complainsBloc.add(TabChanged(index));
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: AppStyles.size.body,
                fontWeight:
                    isActive
                        ? AppStyles.weight.heading
                        : AppStyles.weight.regular,
                color: isActive ? AppColors.secondaryDarkest : AppColors.stone,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return BlocProvider(
      create: (context) => ComplainsBloc()..add(LoadComplains()),
      child: Scaffold(
        appBar: CustomAppBar(index: 3),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(16.0),
                vertical: ScreenUtilHelper.height(10.0),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: SizedBox(
                      height: ScreenUtilHelper.height(40),
                      child: SearchBoxRow(),
                    ),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(8)),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: ScreenUtilHelper.height(38),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          ScreenUtilHelper.radius(9),
                        ),
                        border: Border.all(
                          color: AppColors.accentLight,
                          width: ScreenUtilHelper.width(1.0),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RotatedBox(
                            quarterTurns: 1,
                            child: Icon(
                              Icons.tune,
                              size: ScreenUtilHelper.scaleAll(20),
                              color: AppColors.secondaryContrast,
                            ),
                          ),
                          SizedBox(width: ScreenUtilHelper.width(5)),
                          Icon(
                            Icons.sort,
                            size: ScreenUtilHelper.scaleAll(20),
                            color: AppColors.secondaryContrast,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(16.0),
              ),
              child: Container(
                width: double.infinity,
                height: ScreenUtilHelper.height(41),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(ScreenUtilHelper.radius(9)),
                  ),
                  color: const Color.fromRGBO(246, 248, 255, 1),
                ),
                child: BlocBuilder<ComplainsBloc, ComplainsState>(
                  builder: (context, state) {
                    return Row(
                      children: <Widget>[
                        _buildTabItem(context, 'Student', 0),
                        Container(
                          width: ScreenUtilHelper.width(1),
                          height: ScreenUtilHelper.height(24.0),
                          color: AppColors.blackDisabled,
                        ),
                        _buildTabItem(context, 'Staff', 1),
                      ],
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: BlocBuilder<ComplainsBloc, ComplainsState>(
                builder: (context, state) {
                  return IndexedStack(
                    index: state.selectedTabIndex,
                    children: const [StudentTabContent(), StaffTabContent()],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
