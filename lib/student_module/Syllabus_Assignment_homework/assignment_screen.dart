import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/app_decorations.dart';
import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import 'custom/assignment_container.dart';
import 'custom/toggle.dart';
import 'homework-screen.dart';
import '../../../core/utils/screen_util_helper.dart';

class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({super.key});

  @override
  _AssignmentScreenState createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  bool _isAssignment = true;

  void _handleToggleChanged(bool isAssignment) {
    setState(() {
      _isAssignment = isAssignment;
    });
    print('Selected: \${_isAssignment ? "Assignments" : "Homework"}');
  }

  @override
  Widget build(BuildContext context) {
    /*ScreenUtilHelper.init(context);*/

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        elevation: 0.5,
        titleSpacing: 0, // Removes default extra padding
        title: Row(
          children: [
            const SizedBox(width: 16), // Left padding
            Image.asset(
              'assets/images/edudibon.png',
              height: 30,
            ),
            const Spacer(),
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  icon: Icon(Icons.notifications_none, color: Colors.black, size: 30),
                  onPressed: () {},
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: const Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8), // Right padding
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.instance.width * 0.04,
              vertical: AppSizes.instance.height * 0.01,
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back_ios),
                  onPressed: () {
                    context.pop();
                  },
                ),
                Expanded(
                  child: SizedBox(
                    height: AppSizes.instance.height * 0.05,
                    child: AssignmentHomeworkToggle(
                      onToggleChanged: _handleToggleChanged,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: AppSizes.instance.height * 0.01,
                ),
                fillColor: AppColors.parchment,
                filled: true,
                hintText: 'Search...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.mic),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          if (_isAssignment)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.instance.width * 0.04,
              ),
              child: Row(
                children: [
                  _buildFilterContainer(Icon(Icons.filter_alt_rounded, color: AppColors.slate)),
                  SizedBox(width: AppSizes.instance.width * 0.02
                    /*ScreenUtilHelper.scaleWidth(8.0)*/),
                  _buildFilterContainer(Row(
                    children: [
                      Text('Completed',
                          style: AppSizes.instance.textTheme.bodySmall!.copyWith(color: AppColors.black)),
                      Icon(Icons.keyboard_arrow_down, color: AppColors.slate),
                    ],
                  )),
                  SizedBox(width: ScreenUtilHelper.scaleWidth(8.0)),
                  _buildFilterContainer(Row(
                    children: [
                      Text('Pending',
                          style: AppSizes.instance.textTheme.bodySmall!.copyWith(color: AppColors.black)),
                      Icon(Icons.keyboard_arrow_down, color: AppColors.slate),
                    ],
                  )),
                ],
              ),
            ),
          Expanded(
            child: _isAssignment ? _buildAssignmentsScreen() : HomeworkScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterContainer(Widget child) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.instance.width * 0.03,
        vertical: AppSizes.instance.height * 0.008,
      ),
      decoration: BoxDecoration(
        color: AppColors.parchment,
        borderRadius: BorderRadius.circular(
          AppSizes.instance.width * 0.02,
        ),
      ),
      child: child,
    );
  }

  Widget _buildAssignmentsScreen() {
    return ListView(
      children: [
        AssignmentContainer(
          title: 'Assignment 1',
          issueDate: '20/07/2025',
          description:
          'Description of the assignment Lorem ipsum dolor sit almet ,\nconsecteur adipiscing elit, sed do siudmod tempor \nincidunt ut labore',
          lastDate: '23/07/2025',
        ),
        AssignmentContainer(
          title: 'Assignment 2',
          issueDate: '21/07/2025',
          description:
          'Description of the assignment Lorem ipsum dolor sit almet ,\nconsecteur adipiscing elit, sed do siudmod tempor \nincidunt ut labore',
          lastDate: '24/07/2025',
        ),
        AssignmentContainer(
          title: 'Assignment 3',
          issueDate: '22/07/2025',
          description:
          'Description of the assignment Lorem ipsum dolor sit almet ,\nconsecteur adipiscing elit, sed do siudmod tempor \nincidunt ut labore',
          lastDate: '25/07/2025',
        ),
      ],
    );
  }
}
