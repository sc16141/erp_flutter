import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_styles.dart';
import 'package:edudibon_flutter_bloc/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../../widgets/search_box_row.dart';
import '../bloc/occupancy_bloc.dart';

class RoomListScreen extends StatefulWidget {
  const RoomListScreen({super.key});

  @override
  State<RoomListScreen> createState() => _RoomListScreenState();
}

class _RoomListScreenState extends State<RoomListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ["All Rooms", "Occupied", "Available"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        // No need to call filter here, it's handled by tapping the tab
      }
    });
    context.read<OccupancyBloc>().add(LoadRoomList());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: CustomAppBar(index: 0),
      // appBar: AppBar(
      //   title: Image.asset(
      //     'assets/images/edudibon_logo.png',
      //     width: ScreenUtilHelper.width(100),
      //     height: ScreenUtilHelper.height(50),
      //   ),
      //   actions: [
      //     IconButton(
      //       icon: Icon(Icons.notifications, color: theme.primaryColor),
      //       onPressed: () {},
      //     ),
      //   ],
      //   bottom: TabBar(
      //     controller: _tabController,
      //     labelColor: theme.primaryColor,
      //     unselectedLabelColor: AppColors.ash,
      //     indicatorColor: theme.primaryColor,
      //     tabs: _tabs.map((String tab) => Tab(text: tab)).toList(),
      //     onTap: (index) {
      //       context.read<OccupancyBloc>().add(FilterRooms(_tabs[index]));
      //     },
      //   ),
      // ),
      body: BlocBuilder<OccupancyBloc, OccupancyState>(
        builder: (context, state) {
          if (state is OccupancyLoading && state is! RoomListLoadSuccess) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is RoomListLoadSuccess) {
            if (state.rooms.isEmpty) {
              return Center(
                child: Text(
                  'No rooms found for "${state.currentFilter}".',
                  style: AppStyles.bodySmall,
                ),
              );
            }
            Map<String, List<Room>> roomsByFloor = {};
            for (var room in state.rooms) {
              roomsByFloor.putIfAbsent(room.floor, () => []).add(room);
            }

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.xl,
                    vertical: AppSizes.xl,
                  ),
                  child: buildSearchBar(context),
                ),
                TabBar(
                  controller: _tabController,
                  labelColor: theme.primaryColor,
                  unselectedLabelColor: AppColors.ash,
                  indicatorColor: theme.primaryColor,
                  tabs: _tabs.map((String tab) => Tab(text: tab)).toList(),
                  onTap: (index) {
                    context.read<OccupancyBloc>().add(
                      FilterRooms(_tabs[index]),
                    );
                  },
                ),

                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
                    children: [
                      _buildLegend(context),
                      SizedBox(height: ScreenUtilHelper.height(16)),
                      ...roomsByFloor.entries.map((entry) {
                        String floor = entry.key;
                        List<Room> roomsOnFloor = entry.value;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: ScreenUtilHelper.height(8),
                              ),
                              child: Text(
                                floor,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: AppSizes.fontSizeXl,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    crossAxisSpacing: ScreenUtilHelper.width(8),
                                    mainAxisSpacing: ScreenUtilHelper.height(8),
                                    childAspectRatio: 1.0,
                                  ),
                              itemCount: roomsOnFloor.length,
                              itemBuilder: (context, index) {
                                final room = roomsOnFloor[index];
                                return _RoomCard(
                                  room: room,
                                  onTap:
                                      () => context.push(
                                        AppRoutes.hostelOccupancyRoomDetail,
                                        extra: room.roomNumber,
                                      ),
                                );
                              },
                            ),
                            SizedBox(height: ScreenUtilHelper.height(20)),
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ],
            );
          }
          if (state is OccupancyError) {
            return Center(
              child: Text(
                'Error: ${state.message}',
                style: AppStyles.bodySmall,
              ),
            );
          }
          return Center(
            child: Text(
              'Select a filter to view rooms.',
              style: AppStyles.bodySmall,
            ),
          );
        },
      ),
    );
  }

  Widget buildSearchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: ScreenUtilHelper.scaleHeight(40),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                ScreenUtilHelper.scaleAll(8.0),
              ),
              border: Border.all(color: AppColors.silver, width: 1.0),
            ),
            child: SearchBoxRow(),
          ),
        ),
        SizedBox(width: ScreenUtilHelper.scaleWidth(8)),
        Container(
          height: ScreenUtilHelper.scaleHeight(40),
          width: ScreenUtilHelper.scaleWidth(40),
          decoration: BoxDecoration(
            color: AppColors.bluishLightBackgroundshilu,
            borderRadius: BorderRadius.circular(ScreenUtilHelper.scaleAll(9)),
          ),
          child: const Icon(
            Icons.filter_list,
            size: 22,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildLegend(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _LegendItem(color: AppColors.cloud, label: "Vacant"),
        SizedBox(width: ScreenUtilHelper.width(10)),
        _LegendItem(
          color: AppColors.success.withValues(alpha: .5),
          label: "Occupied",
        ),
        SizedBox(width: ScreenUtilHelper.width(10)),
        _LegendItem(
          color: AppColors.pendingAlt.withValues(alpha: .5),
          label: "Pending",
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: AppSizes.instance.width * 0.085,
          height: AppSizes.instance.width * 0.0465,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppSizes.lg),
          ),
          margin: EdgeInsets.only(right: ScreenUtilHelper.width(4)),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: AppSizes.fontSizeSm,
            color: AppColors.black,
          ),
        ),
      ],
    );
  }
}

class _RoomCard extends StatelessWidget {
  final Room room;
  final VoidCallback onTap;

  const _RoomCard({required this.room, required this.onTap});

  Color _getBedColor(BedStatus status) {
    switch (status) {
      case BedStatus.vacant:
        return AppColors.cloud;
      case BedStatus.occupied:
        return AppColors.success.withValues(alpha: .5);
      case BedStatus.pending:
        return AppColors.pendingAlt.withValues(alpha: .5);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardColor.withValues(alpha: .5),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                room.roomNumber,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: AppSizes.fontSizeLg,
                ),
              ),
              SizedBox(height: ScreenUtilHelper.height(8)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children:
                    room.beds.map((bedStatus) {
                      return Container(
                        width: ScreenUtilHelper.width(15),
                        height: ScreenUtilHelper.height(10),
                        decoration: BoxDecoration(
                          color: _getBedColor(bedStatus),
                          borderRadius: BorderRadius.circular(
                            ScreenUtilHelper.radius(2),
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
