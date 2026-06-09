// filename: timetable_management_screen.dart

import 'package:edudibon_flutter_bloc/admin_module/timetable_exam_scheduling/screens/timetable_management_Screen.dart';
import 'package:edudibon_flutter_bloc/widgets/tab_bart_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ✅ Imports for app-specific utils
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/utils/screen_util_helper.dart';

// ✅ Imports for child screens and custom widgets
import '../../../teacher_module/teacher_assessment/widgets/custom_tab_bar.dart';
import 'substituion_screen.dart';
import 'updated_timetable_screen.dart';
import 'view_timetable_screen.dart';

class TimetableManagementScreen extends StatefulWidget {
  const TimetableManagementScreen({super.key});

  @override
  State<TimetableManagementScreen> createState() =>
      _TimetableManagementScreenState();
}

class _TimetableManagementScreenState extends State<TimetableManagementScreen> {
  int selectedIndex = 0;
  List<Map<String, String?>>? _timetableData;
  bool _isEditingTimetable = false;
  String? _selectedClass;
  final List<String> _classOptions = ['Class VIII', 'Class IX', 'Class X'];
  bool _isDropdownOpen = false;

  // ✅ NEW: Key to get the size of the dropdown box
  final GlobalKey _dropdownKey = GlobalKey();
  // ✅ NEW: State variable to store the calculated dropdown width
  double _dropdownWidth = 0;

  final List<String> options = [
    'Update Timetable',
    'View Timetable',
    'Substitution',
  ];

  void _updateTimetableData(List<Map<String, String?>> data) {
    setState(() {
      _timetableData = data;
      _isEditingTimetable = false;
      selectedIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(16),
                vertical: ScreenUtilHelper.height(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/edudibon.png',
                    height: ScreenUtilHelper.height(30),
                  ),
                  const Icon(
                    CupertinoIcons.bell,
                    size: 28,
                  ),
                ],
              ),
            ),

            // Back arrow and Title
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(16),
                vertical: ScreenUtilHelper.height(8),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => GoRouter.of(context).pop(),
                    child: const Icon(CupertinoIcons.back, size: 24),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(8)),
                  Text(
                    "Timetable Management",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: ScreenUtilHelper.height(16)),

            // Custom tab bar widget
            CustomTabBarForAll(
              selectedIndex: selectedIndex,
              options: options,
              onTabSelected: (index) {
                setState(() {
                  selectedIndex = index;
                  _isEditingTimetable = false;
                });
              },
            ),

            SizedBox(height: ScreenUtilHelper.height(24)),

            // Main content area
            Expanded(
              child: getSelectedWidget(),
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to build the class selection UI
  Widget _buildClassSelectionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom Dropdown Button
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _isDropdownOpen = !_isDropdownOpen;
                      // ✅ UPDATED: Calculate and store the dropdown width on tap
                      if (_isDropdownOpen) {
                        final RenderBox renderBox = _dropdownKey.currentContext?.findRenderObject() as RenderBox;
                        _dropdownWidth = renderBox.size.width;
                      }
                    });
                  },
                  child: Container(
                    // ✅ UPDATED: Added a key to get a reference to this widget
                    key: _dropdownKey,
                    height: ScreenUtilHelper.height(56),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryDark,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _selectedClass ?? 'Select Class',
                          style: TextStyle(
                            fontSize: 16,
                            color: _selectedClass == null
                                ? AppColors.black
                                : AppColors.primaryDark,
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: ScreenUtilHelper.width(16)),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: TextButton(
                  onPressed: () {
                    if (_selectedClass != null) {
                      setState(() {
                        _isEditingTimetable = true;
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select a class first.'),
                        ),
                      );
                    }
                  },
                  child: Text(
                    'Show Timetable',
                    style: TextStyle(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Dropdown Options
          if (_isDropdownOpen)
            Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                // ✅ UPDATED: Use the calculated width instead of a hardcoded value
                width: _dropdownWidth,
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.border,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _classOptions.map((String classOption) {
                      return InkWell(
                        onTap: () {
                          setState(() {
                            _selectedClass = classOption;
                            _isDropdownOpen = false;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 10),
                          width: double.infinity,
                          child: Text(
                            classOption,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Main logic to switch between widgets
  Widget getSelectedWidget() {
    switch (selectedIndex) {
      case 0:
        if (_isEditingTimetable) {
          return UpdateTimetableScreen(
            className: _selectedClass!,
            onTimetableSaved: _updateTimetableData,
            onCancel: () {
              setState(() {
                _isEditingTimetable = false;
              });
            },
          );
        } else {
          return _buildClassSelectionView();
        }
      case 1:
        return _timetableData != null
            ? ViewTimetableScreen(timetableData: _timetableData!)
            : const Center(
          child: Text(
            'No timetable data available.',
            textAlign: TextAlign.center,
          ),
        );
      case 2:
        return const SubstitutionScreen();
      default:
        return const SizedBox();
    }
  }
}