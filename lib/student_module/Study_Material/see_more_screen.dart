import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/routes/app_routes.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/utils/screen_util_helper.dart';
import '../../../widgets/study_material_widgets/subject_card.dart';
import '../../widgets/custom_app_bar.dart';
import 'bloc/see_more_bloc.dart';
import 'bloc/see_more_event.dart';
import 'bloc/see_more_state.dart';
import 'model/study_material_model.dart';
import 'view_more_screen.dart';

class SeeMoreScreen extends StatelessWidget {
  final StudyMaterial subject;

  const SeeMoreScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SeeMoreBloc()..add(LoadMaterials()),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar(index: 1, title: 'Study Material', ), /*AppBar(
          title: const Center(child: Text("Study Material")),
          backgroundColor: AppColors.white,
          elevation: 0.5,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.black),
            onPressed: () => GoRouter.of(context).pop(),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications, color: AppColors.black),
              onPressed: () {},
            ),
          ],
        ),*/
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔍 Search Bar
            Padding(
              padding:  EdgeInsets.all(AppSizes.lg),
              child: SearchBoxRow(backgroundColor: AppColors.grey.withValues(alpha: 0.2)),
            ),

            /// 📝 Header Subtitle
            Padding(
              padding: EdgeInsets.all(
                AppSizes.xl,
                /*ScreenUtilHelper.scaleWidth(16),*/
              ),
              child: Text(
                "Download solved question papers",
                style: AppSizes.instance.textTheme.headlineSmall?.copyWith(
                  color: AppColors.ash,
                  fontSize: AppSizes.fontSizeLg,
                )
              ),
            ),
            SizedBox(height: AppSizes.lg),

            /// 📝 Header Title
            Padding(
              padding: EdgeInsets.all(
                 AppSizes.xl,
              ),
              child: Text(
                "Study Material",
                style: AppSizes.instance.textTheme.headlineMedium?.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                  fontSize: AppSizes.fontSizeLg,
              ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.scaleHeight(8)),

            /// 📚 Study Material List
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.scaleWidth(16),
                ),
                child: BlocBuilder<SeeMoreBloc, SeeMoreState>(
                  builder: (context, state) {
                    if (state is SeeMoreLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is SeeMoreLoaded) {
                      return state.materials.isNotEmpty
                          ? ListView.separated(
                        itemCount: state.materials.length,
                        separatorBuilder:
                            (_, __) => SizedBox(
                          height: ScreenUtilHelper.scaleHeight(10),
                        ),
                        itemBuilder: (context, index) {
                          final material = state.materials[index];
                          return SubjectCard(
                            subject: material,
                            buttonText: "View More",
                            onTap:
                                () => context.push(
                              AppRoutes.studyMaterialsDetails,
                              extra: material,
                            ),
                          );
                        },
                      )
                          : Center(
                        child: Text(
                          "No matching results found.",
                          style: AppSizes.instance.textTheme.bodyMedium?.copyWith(
                            color: AppColors.ash,
                            fontSize: AppSizes.fontSizeSm,
                          ),
                          /* TextStyle(
                            fontSize: ScreenUtilHelper.scaleText(18),
                            color: AppColors.error,
                          ),*/
                        ),
                      );
                    } else {
                      return const Center(child: Text("Failed to load data."));
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}