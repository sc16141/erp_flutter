import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../routes/app_routes.dart';
import '../../../models/visitor_pass_model.dart';
import '../bloc/visitor_bloc.dart';

class VisitorListScreen extends StatefulWidget {
  const VisitorListScreen({super.key});

  @override
  State<VisitorListScreen> createState() => _VisitorListScreenState();
}

class _VisitorListScreenState extends State<VisitorListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<VisitorBloc>().add(LoadVisitorList());
  }

  String _getStatusText(VisitorStatus status) {
    switch (status) {
      case VisitorStatus.newRequest:
        return 'New';
      case VisitorStatus.pending:
        return 'Pending';
      case VisitorStatus.approved:
        return 'Approved';
      case VisitorStatus.denied:
        return 'Denied';
    }
  }

  Color _getStatusColor(VisitorStatus status, ThemeData theme) {
    switch (status) {
      case VisitorStatus.newRequest:
        return AppColors.info;
      case VisitorStatus.pending:
        return AppColors.halfDayRed;
      case VisitorStatus.approved:
        return AppColors.success;
      case VisitorStatus.denied:
        return theme.colorScheme.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(index: 3),
      body: BlocConsumer<VisitorBloc, VisitorState>(
        listener: (context, state) {
          if (state is VisitorError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is VisitorActionSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is VisitorLoading && state is! VisitorListLoadSuccess) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is VisitorListLoadSuccess) {
            if (state.visitorPasses.isEmpty) {
              return const Center(child: Text('No visitor passes found.'));
            }
            return Column(
              children: [
                buildSearchBar(context),
                SizedBox(height: ScreenUtilHelper.scaleHeight(20)),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(16.0),
                    vertical: ScreenUtilHelper.height(0),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.xxl,
                        vertical: AppSizes.xxl,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardColor.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        textAlign: TextAlign.center,
                        "Visitor Management",
                        style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                          fontSize: AppSizes.fontSizeXXL,
                          color: AppColors.primary1,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: ScreenUtilHelper.height(10)),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(ScreenUtilHelper.width(12.0)),
                    itemCount: state.visitorPasses.length,
                    itemBuilder: (context, index) {
                      final pass = state.visitorPasses[index];
                      return _VisitorPassCard(
                        pass: pass,
                        statusText: _getStatusText(pass.status),
                        statusColor: _getStatusColor(pass.status, theme),
                        onApprove:
                            pass.status == VisitorStatus.newRequest
                                ? () => context.read<VisitorBloc>().add(
                                  ApproveVisitorPass(pass.id),
                                )
                                : null,
                        onDeny:
                            pass.status == VisitorStatus.newRequest
                                ? () => context.read<VisitorBloc>().add(
                                  DenyVisitorPass(pass.id),
                                )
                                : null,
                        onMoreTap:
                            pass.status != VisitorStatus.newRequest
                                ? () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "More details (not implemented)",
                                      ),
                                    ),
                                  );
                                }
                                : null,
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return const Center(child: Text('Tap to load visitor passes.'));
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.hostelVisitorForm),
        label: Text(
          'Create',
          style: AppStyles.body.copyWith(color: AppColors.white),
        ),
        icon: Icon(
          Icons.add,
          size: ScreenUtilHelper.scaleAll(24),
          color: AppColors.white,
        ),
        backgroundColor: AppColors.primaryMedium,
      ),
    );
  }
}

class _VisitorPassCard extends StatelessWidget {
  final VisitorPass pass;
  final String statusText;
  final Color statusColor;
  final VoidCallback? onApprove;
  final VoidCallback? onDeny;
  final VoidCallback? onMoreTap;

  const _VisitorPassCard({
    required this.pass,
    required this.statusText,
    required this.statusColor,
    this.onApprove,
    this.onDeny,
    this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final DateFormat dateFormat = DateFormat('dd/MM/yyyy');

    return Card(
      margin: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(8.0)),
      color: AppColors.cardColor.withValues(alpha: 0.5),
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16.0)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dateFormat.format(pass.date),
              style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                color: AppColors.ash,
                fontSize: AppSizes.fontSizeSm,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Visitor Pass ${pass.id.replaceAll("vp", "2025 2536 ")}',
                  style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                    fontSize: AppSizes.fontSizeLg,
                  ),
                ),
                Text(
                  statusText,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            SizedBox(height: ScreenUtilHelper.height(8)),
            _buildDetailRow('Name', pass.visitorName, theme, context),
            _buildDetailRow('Student', pass.studentName, theme, context),
            if (pass.status == VisitorStatus.newRequest) ...[
              _buildDetailRow('Class', pass.studentClass, theme, context),
              _buildDetailRow('Relation', pass.relation, theme, context),
            ],
            _buildDetailRow('Purpose', pass.purpose, theme, context),
            if (pass.status == VisitorStatus.newRequest) ...[
              _buildDetailRow(
                'Visit number',
                pass.visitNumber.toString(),
                theme,
                context,
              ),
              _buildDetailRow('In Time', pass.inTime ?? 'N/A', theme, context),
              _buildDetailRow(
                'Out Time',
                pass.outTime ?? 'N/A',
                theme,
                context,
              ),
              _buildDetailRow(
                'Reason',
                pass.reasonForVisit ?? 'N/A',
                theme,
                context,
              ),
            ],
            SizedBox(height: ScreenUtilHelper.height(10)),
            if (onApprove != null && onDeny != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton(
                    onPressed: onDeny,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: AppSizes.xxl),
                      foregroundColor: theme.colorScheme.error,
                      side: BorderSide(color: theme.colorScheme.error),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Denial',
                      style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                        color: AppColors.halfDayRed,
                        fontSize: AppSizes.fontSizeLg,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(20)),
                  ElevatedButton(
                    onPressed: onApprove,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: AppSizes.xxl),
                      backgroundColor: AppColors.primaryMedium,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Approve',
                      style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                        color: AppColors.white,
                        fontSize: AppSizes.fontSizeLg,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              )
            else if (onMoreTap != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: onMoreTap,
                  child: Text(
                    'More',
                    style: TextStyle(color: theme.primaryColor),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value,
    ThemeData theme,
    BuildContext context,
  ) {
    ScreenUtilHelper.init(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(2.0)),
      child: Row(
        children: [
          SizedBox(
            width: ScreenUtilHelper.width(100),
            child: Text(
              '$label:',
              style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                color: AppColors.black,
                fontSize: AppSizes.fontSizeLg,
                fontWeight: FontWeight.w200,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppSizes.instance.textTheme.bodySmall?.copyWith(
                color: AppColors.black,
                fontSize: AppSizes.fontSizeLg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildSearchBar(BuildContext context) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: AppSizes.xxl),
    child: Row(
      children: [
        Expanded(child: SearchBoxRow()),
        SizedBox(width: ScreenUtilHelper.scaleWidth(8)),
        Container(
          height: ScreenUtilHelper.scaleHeight(40),
          width: ScreenUtilHelper.scaleWidth(40),
          decoration: BoxDecoration(
            color: AppColors.bluishLightBackgroundshilu,
            borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleAll(9)),
          ),
          child: Icon(Icons.sort, size: 22, color: AppColors.primary),
        ),
      ],
    ),
  );
}
