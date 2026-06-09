// filename: create_new_message.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/screen_util_helper.dart';
import '../bloc/notice/notice_bloc.dart';
import '../model/notice_model.dart';
import '../widgets/success_dialog_content.dart';

class CreateNewMesage extends StatefulWidget {
  const CreateNewMesage({super.key});

  @override
  State<CreateNewMesage> createState() => _CreateNewMesageState();
}

class _CreateNewMesageState extends State<CreateNewMesage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _recipientGridScrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    _recipientGridScrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(10.0)),
          ),
          insetPadding: EdgeInsets.all(ScreenUtilHelper.width(10)),
          child: const SuccessDialogContent(isPublish: true),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return BlocBuilder<NoticeBloc, NoticeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.white,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios_new, color: AppColors.primaryDarker),
              onPressed: () => context.pop(),
            ),
            title: Text(
              'Notice',
              style: TextStyle(
                fontSize: ScreenUtilHelper.fontSize(20),
                fontWeight: FontWeight.w600,
                color: AppColors.primaryDarker,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(ScreenUtilHelper.width(16.0)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Recipients'),
                _buildRecipientTypeDropdown(context, state),
                SizedBox(height: ScreenUtilHelper.height(20)),

                _buildSectionTitle('Send via'),
                _buildSendViaDropdown(context, state),
                SizedBox(height: ScreenUtilHelper.height(20)),

                // ✅ Select All Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: state.selectAll,
                      onChanged: (value) {
                        context.read<NoticeBloc>().add(
                          ToggleSelectAllRecipients(value ?? false),
                        );
                      },
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    Text(
                      "Select All",
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.fontSize(15),
                        fontWeight: FontWeight.w600,
                        color: AppColors.slate,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Flexible(
                      flex: 3,
                      child: TextField(
                        controller: _searchController,
                        maxLines: 1,
                        style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)),
                        decoration: InputDecoration(
                          hintText: 'Search by name',
                          hintStyle: TextStyle(
                            color: AppColors.ash,
                            fontSize: ScreenUtilHelper.fontSize(12),
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            size: ScreenUtilHelper.scaleAll(16),
                            color: AppColors.ash,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: ScreenUtilHelper.width(8),
                            vertical: ScreenUtilHelper.height(10),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(6.0)),
                          ),
                        ),
                        onChanged: (value) {
                          context.read<NoticeBloc>().add(SearchRecipients(value));
                        },
                      ),
                    ),
                    SizedBox(width: ScreenUtilHelper.width(8)),
                    Flexible(
                      flex: 2,
                      child: TextButton.icon(
                        icon: Icon(Icons.person_add_alt_1, size: ScreenUtilHelper.scaleAll(18)),
                        label: Text(
                          'Add',
                          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)),
                          overflow: TextOverflow.ellipsis,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),

                SizedBox(height: ScreenUtilHelper.height(10)),
                _buildRecipientGrid(context, state),
                SizedBox(height: ScreenUtilHelper.height(20)),

                // Title
                _buildSectionTitle('Title'),
                TextField(
                  controller: _titleController,
                  minLines: 2,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.all(12),
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.height(20)),

                // Subject (conditional)
                if (state.shouldShowSubjectField) ...[
                  _buildSectionTitle('Subject'),
                  TextField(
                    controller: _subjectController,
                    minLines: 2,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(12),
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(20)),
                ],

                // Message
                _buildSectionTitle('Message'),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.ash),
                    borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8.0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              backgroundColor: AppColors.parchment,
                              padding: EdgeInsets.symmetric(
                                horizontal: ScreenUtilHelper.width(12),
                                vertical: ScreenUtilHelper.height(6),
                              ),
                            ),
                            child: Text(
                              'Add Template',
                              style: TextStyle(
                                fontSize: ScreenUtilHelper.fontSize(12),
                                color: AppColors.blackHighEmphasis,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Divider(height: ScreenUtilHelper.height(1), color: AppColors.ash),
                      _buildFormattingToolbar(),
                      _buildFormattingToolbarRow2(),
                      TextField(
                        controller: _messageController,
                        minLines: 6,
                        maxLines: null,
                        decoration: const InputDecoration(
                          hintText: 'Type your message here...',
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(12),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: ScreenUtilHelper.height(30)),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final newNotice = Notice(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: _titleController.text,
                        body: _messageController.text,
                        status: 'Draft',
                        statusColor: AppColors.warningAccent,
                        bgColor: AppColors.ivory,
                        barColor: AppColors.dottedLineColor,
                        sentTo: state.selectedRecipientType,
                        showEditDelete: true,
                      );
                      context.read<NoticeBloc>().add(CreateNotice(newNotice));
                      _showSuccessDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDarker,
                      foregroundColor: AppColors.white,
                      padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(14.0)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8.0)),
                      ),
                    ),
                    child: Text(
                      'Publish',
                      style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
                    ),
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.height(20)),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= Helpers =================

  Widget _buildRecipientTypeDropdown(BuildContext context, NoticeState state) {
    return DropdownButtonFormField<String>(
      value: state.selectedRecipientType,
      items: ['Parents', 'Teachers', 'All'].map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: TextStyle(
              fontSize: ScreenUtilHelper.fontSize(15),
              fontWeight: FontWeight.w600,
              color: AppColors.slate,
            ),
          ),
        );
      }).toList(),
      onChanged: (String? value) {
        if (value != null) {
          context.read<NoticeBloc>().add(SelectRecipientType(value));
        }
      },
      decoration: const InputDecoration(border: OutlineInputBorder()),
      icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.ash),
    );
  }

  Widget _buildSendViaDropdown(BuildContext context, NoticeState state) {
    return DropdownButtonFormField<String>(
      value: state.selectedSendVia,
      items: ['Email', 'Text'].map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: TextStyle(
              fontSize: ScreenUtilHelper.fontSize(15),
              fontWeight: FontWeight.w600,
              color: AppColors.slate,
            ),
          ),
        );
      }).toList(),
      onChanged: (String? value) {
        if (value != null) {
          context.read<NoticeBloc>().add(SelectSendVia(value));
        }
      },
      decoration: const InputDecoration(border: OutlineInputBorder()),
      icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.ash),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtilHelper.height(8.0)),
      child: Text(
        title,
        style: TextStyle(
          fontSize: ScreenUtilHelper.fontSize(16),
          fontWeight: FontWeight.w600,
          color: AppColors.graphite,
        ),
      ),
    );
  }

  Widget _buildRecipientGrid(BuildContext context, NoticeState state) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(maxHeight: ScreenUtilHelper.height(120)),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cloud),
        borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(6)),
      ),
      child: Scrollbar(
        controller: _recipientGridScrollController,
        thumbVisibility: true,
        child: SingleChildScrollView(
          controller: _recipientGridScrollController,
          padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
          child: Wrap(
            spacing: ScreenUtilHelper.width(8),
            runSpacing: ScreenUtilHelper.height(8),
            children: List.generate(state.filteredRecipients.length, (index) {
              final recipient = state.filteredRecipients[index];
              final isSelected = state.selectedRecipients[index];
              return InkWell(
                onTap: () {
                  context.read<NoticeBloc>().add(
                    ToggleRecipientSelection(index, !isSelected),
                  );
                },
                child: Container(
                  width: ScreenUtilHelper.width(90),
                  padding: EdgeInsets.all(ScreenUtilHelper.width(6)),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(6.0)),
                    border: Border.all(
                      color: isSelected ? AppColors.silver : AppColors.cloud,
                    ),
                    color: isSelected ? AppColors.silver : null,
                  ),
                  child: Column(
                    children: [
                      Text(
                        recipient.name,
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.fontSize(10),
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        recipient.number,
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.fontSize(10),
                          color: AppColors.slate,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildFormattingToolbar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(8.0)),
      child: Row(
        children: [
          _buildToolbarIcon(Icons.format_align_left),
          _buildToolbarIcon(Icons.format_align_center),
          _buildToolbarIcon(Icons.format_align_right),
          _buildToolbarIcon(Icons.format_list_numbered),
          _buildToolbarIcon(Icons.format_list_bulleted),
        ],
      ),
    );
  }

  Widget _buildFormattingToolbarRow2() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(8.0)),
      child: Row(
        children: [
          _buildToolbarIcon(Icons.format_color_text),
          _buildToolbarIcon(Icons.format_color_fill),
          _buildToolbarIcon(Icons.format_bold),
          _buildToolbarIcon(Icons.format_italic),
          _buildToolbarIcon(Icons.format_underline),
          _buildToolbarIcon(Icons.link),
          _buildToolbarIcon(Icons.image_outlined),
        ],
      ),
    );
  }

  Widget _buildToolbarIcon(IconData icon) {
    return IconButton(
      icon: Icon(icon, size: ScreenUtilHelper.scaleAll(18)),
      onPressed: () {},
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      splashRadius: ScreenUtilHelper.radius(18),
      color: AppColors.slate,
    );
  }
}
