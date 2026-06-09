import 'package:flutter/material.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';
import '../features/email/bloc/email_list/email_list_bloc.dart';

class EmailListItem extends StatelessWidget {
  final Email email;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onMenuTap;

  const EmailListItem({
    Key? key,
    required this.email,
    required this.isSelected,
    required this.onTap,
    required this.onMenuTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final avatarColor =
    email.senderInitial == 'A' ? AppColors.blackHighEmphasis : AppColors.primaryDarker;
    final avatarTextColor = AppColors.white;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSizes.xl,
        vertical: AppSizes.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
        border: isSelected
            ? Border.all(color: AppColors.primaryDarker, width: 2.0)
            : null,
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSizes.xl,
          vertical: AppSizes.lg,
        ),
        leading: CircleAvatar(
          radius: AppSizes.iconXLg,
          backgroundColor: avatarColor,
          child: Text(
            email.senderInitial,
            style: TextStyle(
              fontSize: AppSizes.fontSizeXl,
              fontWeight: AppStyles.weight.heading,
              color: avatarTextColor,
            ),
          ),
        ),
        title: Text(
          email.senderName,
          style: TextStyle(fontWeight: AppStyles.weight.heading, fontSize: AppSizes.fontSizeXl, ),
        ),
        subtitle: Text(
          email.snippet,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColors.stone,
            fontSize: AppSizes.fontSizeLg,
          ),
        ),
        trailing: IconButton(
          icon: Icon(Icons.more_vert, color: AppColors.slate,size: AppSizes.iconLg,),
          onPressed: onMenuTap,
        ),
        onTap: onTap,
      ),
    );
  }
}

