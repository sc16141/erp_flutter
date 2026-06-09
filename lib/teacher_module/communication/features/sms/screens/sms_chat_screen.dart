import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_sizes.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../widgets/search_box_row.dart';

class SmsChatScreen extends StatefulWidget {
  final String conversationId;
  final String contactName;
  final String avatarInitial;

  const SmsChatScreen({
    Key? key,
    required this.conversationId,
    required this.contactName,
    required this.avatarInitial,
  }) : super(key: key);

  @override
  State<SmsChatScreen> createState() => _SmsChatScreenState();
}

class _SmsChatScreenState extends State<SmsChatScreen> {
  bool _selectAll = false;

  @override
  void initState() {
    super.initState();
    AppSizes().initializeSizes(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: AppSizes.iconMd),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        title: Text(
          widget.contactName,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: AppSizes.fontSizeLg,
            fontWeight: AppStyles.weight.heading,
          ),
        ),
        backgroundColor: AppColors.linen,
        elevation: 1,
      ),
      body: Column(
        children: [
          _buildTabs(context),
          const SearchBoxRow(),
          // The line under the search box
          Divider(height: AppSizes.dividerHeight, color:AppColors.blackDivider),
          _buildSelectAllRow(),
          Divider(height: AppSizes.dividerHeight, color: AppColors.stone.withOpacity(0.5)),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return _buildContactTile(context, index);
              },
            ),
          ),
        ],
      ),
      backgroundColor: AppColors.white,
    );
  }

  Widget _buildTabs(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.sm),
      decoration: BoxDecoration(
        color: AppColors.cloud,
        borderRadius: BorderRadius.circular(AppSizes.xl),
      ),
      margin: EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.md),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: AppSizes.sm, horizontal: AppSizes.md),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppSizes.xl),
              ),
              child: Center(
                child: Text(
                  'Incoming',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.primary,
                    fontWeight: AppStyles.weight.heading,
                    fontSize: AppSizes.fontSizeSm,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: AppSizes.md),
          // Vertical divider between tabs
          Text("|", style: TextStyle(color: AppColors.stone.withOpacity(0.5), fontSize: AppSizes.fontSizeLg)),
           Container(
            height: AppSizes.md * 1.5,
            width: 1.0, // A thin vertical line
            color: AppColors.stone.withOpacity(0.5),
          ),
          SizedBox(width: AppSizes.md),
          Expanded(
            child: Center(
              child: Text(
                'Outgoing',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.stone,
                  fontSize: AppSizes.fontSizeSm,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectAllRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Select All',
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: AppColors.stone,
              fontSize: AppSizes.fontSizeSm,
            ),
          ),
          Transform.scale(
            scale: 1.2,
            child: Checkbox(
              value: _selectAll,
              onChanged: (bool? value) {
                setState(() {
                  _selectAll = value ?? false;
                });
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.sm),
              ),
              side: BorderSide(
                color: AppColors.primary,
                width: AppSizes.dividerHeight,
              ),
              activeColor: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(BuildContext context, int index) {
    bool isSelected = index == 1;
    String initials = isSelected ? '✓' : 'A';

    return Container(
      padding: EdgeInsets.symmetric(vertical: AppSizes.sm, horizontal: AppSizes.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: AppSizes.iconMd,
            backgroundColor: isSelected ? AppColors.tertiary : AppColors.cloud,
            child: Text(
              initials,
              style: TextStyle(
                fontWeight: AppStyles.weight.heading,
                color: isSelected ? AppColors.primary : AppColors.black,
                fontSize: AppSizes.fontSizeLg,
              ),
            ),
          ),
          SizedBox(width: AppSizes.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Anuja Pradhan',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: AppStyles.weight.heading,
                    fontSize: AppSizes.fontSizeSm,
                  ),
                ),
                SizedBox(height: AppSizes.xs),
                Text(
                  'The term "Lorem ipsum" comes from atin text by the classical philosopher Cicer',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: AppColors.stone,
                    // Reduced font size from fontSizeXs to something smaller
                    fontSize: AppSizes.fontSizeXs // Assuming you have an even smaller font size
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Mon',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: AppColors.stone,
                  fontSize: AppSizes.fontSizeXs,
                ),
              ),
              SizedBox(height: AppSizes.xs),
              CircleAvatar(
                radius: AppSizes.xs * 1.5,
                backgroundColor: AppColors.primary,
                child: Text(
                  '2',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: AppColors.white,
                    fontSize: AppSizes.fontSizeXs,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}