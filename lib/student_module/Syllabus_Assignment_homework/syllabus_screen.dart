import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/screen_util_helper.dart';
import '../../routes/app_routes.dart';
import '../../widgets/search_box_row.dart';
import '../../widgets/two_row_custom_app_bar.dart';
import 'bloc/syllabus_bloc.dart';
import 'bloc/syllabus_event.dart';
import 'bloc/syllabus_state.dart';
import 'custom/syllabus_card.dart';


class SyllabusSearchScreen extends StatelessWidget {
  const SyllabusSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SyllabusBloc()..add(LoadInitialSyllabus()),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar:TwoRowCustomAppBar(pageTitle: "Syllabus List"),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === BODY UPDATE: 'Syllabus List' header add kiya gaya hai ===
              SizedBox(height: AppSizes.xl),
              SearchBoxRow(backgroundColor: AppColors.grey.withValues(alpha: 0.2)),
              SizedBox(height: AppSizes.xl),
              Expanded(
                child: BlocBuilder<SyllabusBloc, SyllabusState>(
                  builder: (context, state) {
                    if (state is SyllabusLoaded && state.syllabusList.isNotEmpty) {
                      return ListView(
                        children: state.syllabusList.map((syllabus) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: ScreenUtilHelper.scaleHeight(12)),
                            child: SyllabusCard(
                              heading: syllabus,
                              description:
                              'Lorem Ipsum is Simply Dummy Text Of \nThe Printing And Typesetting Industry...',
                              onViewMorePressed: () {
                                if (syllabus == "Chemical Bonds") {
                                  context.push(AppRoutes.syllabusChemistry);
                                } else if (syllabus == "Science") {
                                  context.push(AppRoutes.syllabusScience);
                                } else if (syllabus == "Mathematics") {
                                  context.push(AppRoutes.syllabusMath);
                                }
                              },
                              backgroundColor: syllabus == "Chemical Bonds"
                                  ? AppColors.primaryLavender
                                  : syllabus == "Science"
                                  ? AppColors.chapterTile2Bg
                                  : AppColors.chapterTile3Bg,
                            ),
                          );
                        }).toList(),
                      );
                    } else if (state is SyllabusLoaded && state.syllabusList.isEmpty) {
                      return Center(
                        child: Text(
                          'No syllabus found',
                          style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                            fontSize: ScreenUtilHelper.scaleText(14),
                          ),
                        ),
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}