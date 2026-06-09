import 'package:edudibon_flutter_bloc/admin_module/inventory_management/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:edudibon_flutter_bloc/widgets/tab_bart_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// 1. Add the import for your AppColors
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_decorations.dart';
import '../../../core/utils/screen_util_helper.dart';
import '../../routes/app_routes.dart';
import 'bloc/study_material_bloc.dart';
import 'bloc/study_material_event.dart';
import 'model/study_material_model.dart';
import 'see_more_screen.dart';
import '../../../widgets/study_material_widgets/subject_card.dart';
import '../../../widgets/study_material_widgets/tab_selector.dart';

class StudyMaterialScreen extends StatefulWidget {
  const StudyMaterialScreen({super.key});

  @override
  State<StudyMaterialScreen> createState() => _StudyMaterialScreenState();
}

class _StudyMaterialScreenState extends State<StudyMaterialScreen> {
   late int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StudyMaterialBloc()..add(LoadStudyMaterials()),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(index: 1, title: 'Study Material', ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtilHelper.scaleWidth(16),
          ),
          child: Column(
            children: [
              /// 🔍 Search Bar
              Padding(
                padding:  EdgeInsets.all(AppSizes.lg),
                child: SearchBoxRow(backgroundColor: AppColors.grey.withValues(alpha: 0.2)),
              ),

              /// 🔄 Tab Selector

              CustomTabBarForAll(selectedIndex: 0, options: ["Solved Question Paper","Previous Year Question Paper"],
                onTabSelected: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                  },
              ),

              /// 📚 Subject Cards List
              Expanded(
                child: ListView(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(AppSizes.lg),
                      child: SubjectCard(
                        subject: StudyMaterial(title: "Subject title", details: ""),
                        buttonText: "See More",
                        onTap: () => context.push(AppRoutes.studyMaterialsYears, extra: "Mathematics"),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(AppSizes.lg),
                      child: SubjectCard(
                        subject: StudyMaterial(title: "Subject title", details: ""),
                        buttonText: "See More",
                        onTap: () => context.push(AppRoutes.studyMaterialsYears, extra: "Physics"),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(
                        AppSizes.lg,
                      ),
                      child: SubjectCard(
                        subject: StudyMaterial(title: "Subject title", details: ""),
                        buttonText: "See More",
                        onTap: () => context.push(AppRoutes.studyMaterialsYears, extra: "Chemistry"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}