import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _now = DateTime.now();
  DateTime? dateRangeStart;
  DateTime? dateRangeEnd;

  Future<void> refreshDash() async {
    await Future.wait([
      context.read<FetchAnimesCubit>().fetchAnimes(),
      context.read<FetchSearchStatsCubit>().fetchSearchStats(),
    ]);
  }

  @override
  void initState() {
    context.read<FetchUserCubit>().fetchUser();
    dateRangeEnd = DateTime(
      _now.year,
      _now.month,
      _now.day,
    );
    dateRangeStart = DateTime(
      _now.year,
      _now.month,
      _now.day,
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: BlocListener<FetchUserCubit, FetchUserState>(
        listener: (context, state) {
          state.maybeWhen(
            orElse: () {},
            loaded: (result) async {
              if (result != null) {
                await refreshDash();
              }
            },
          );
        },
        child: LiquidPull(
          onRefresh: () async => context.read<FetchUserCubit>().fetchUser(),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Column(
                children: [
                  Stack(
                    children: [
                      Container(height: size.height * 1.5),
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          width: double.infinity,
                          height: 250,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(AssetsPath.appBarBackground),
                              fit: BoxFit.fill,
                            ),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(25),
                              bottomRight: Radius.circular(25),
                            ),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 30,
                              ),
                              ListTile(
                                leading: Container(
                                  width: 45,
                                  height: 45,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.person_outline_rounded,
                                      color: Colors.black,
                                      size: 32,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  'Hello,',
                                  softWrap: true,
                                  style: Theme.of(context).textTheme.labelLarge!
                                      .copyWith(color: Colors.white),
                                ),
                                subtitle:
                                    BlocBuilder<FetchUserCubit, FetchUserState>(
                                      builder: (context, state) {
                                        return state.maybeWhen(
                                          orElse: SizedBox.shrink,
                                          loading: () =>
                                              const ShimmerWidget.rectangular(
                                                height: 50,
                                                width: 100,
                                              ),
                                          loaded: (result) {
                                            return Text(
                                              result?.username ?? '',
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleLarge!
                                                  .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                              maxLines: 1,
                                            );
                                          },
                                        );
                                      },
                                    ),
                                trailing: GestureDetector(
                                  onTap: () => showModalBottomSheet<Widget>(
                                    context: context,
                                    isScrollControlled: true,

                                    builder: (context) => const Wrap(
                                      children: [
                                        ScanActionsSheet(),
                                      ],
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.document_scanner_outlined,
                                    size: 25,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                width: double.infinity,
                                height: 2,
                                margin: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                height: 2.5,
                              ),
                              Container(
                                width: double.infinity,
                                height: 50,
                                margin: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                padding: const EdgeInsets.only(
                                  left: 10,
                                ),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AssetsPath.calendarIcon,
                                      width: 28,
                                      height: 28,
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      _now.formattedDate,
                                      softWrap: true,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 2.5),
                              Container(
                                width: double.infinity,
                                height: 2,
                                margin: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 170,
                        left: 0,
                        right: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Container(
                            height: 120,
                            width: 300,
                            decoration: const BoxDecoration(
                              color: Color(0xFFD1E8FD),
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.fromLTRB(10, 20, 30, 0),
                                  child: Text(
                                    'Upgrade to premium to unlock '
                                    'more\nfeatures!',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    10,
                                    0,
                                    150,
                                    0,
                                  ),
                                  child: GestureDetector(
                                    onTap: () {},
                                    child: const Text(
                                      'View premium features',
                                      maxLines: 2,
                                      softWrap: false,
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                        decorationColor: Colors.orange,
                                        color: Colors.orange,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 230,
                        left: 250,
                        right: 0,
                        child: Image.asset(
                          AssetsPath.bellIcon,
                          width: 100,
                          height: 100,
                        ),
                      ),
                      Positioned(
                        top: 335,
                        left: 0,
                        right: 0,
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 15,
                          ),
                          child: DashboardFilters(
                            onTapToday: () async {
                              setState(() {
                                dateRangeStart = DateTime(
                                  _now.year,
                                  _now.month,
                                  _now.day,
                                );

                                dateRangeEnd = DateTime(
                                  _now.year,
                                  _now.month,
                                  _now.day,
                                );
                              });
                            },
                            onTapYesterday: () async {
                              setState(() {
                                dateRangeStart = DateTime(
                                  _now.year,
                                  _now.month,
                                  _now.day - 1,
                                );

                                dateRangeEnd = DateTime(
                                  _now.year,
                                  _now.month,
                                  _now.day - 1,
                                );
                              });
                            },
                            onTapOneWeek: () async {
                              setState(() {
                                dateRangeStart = DateTime(
                                  _now.year,
                                  _now.month,
                                  _now.day - 7,
                                );

                                dateRangeEnd = DateTime(
                                  _now.year,
                                  _now.month,
                                  _now.day,
                                );
                              });
                            },
                            onTapDateRange: () async {},
                          ),
                        ),
                      ),
                      Positioned(
                        top: 400,
                        left: 15,
                        right: 15,
                        child:
                            BlocBuilder<
                              FetchSearchStatsCubit,
                              FetchSearchStatsState
                            >(
                              builder: (context, state) {
                                return state.maybeWhen(
                                  orElse: SizedBox.shrink,
                                  loading: () => AlignedGridView.count(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 8,
                                    crossAxisSpacing: 8,
                                    itemCount: 4,
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return ShimmerWidget.rectangular(
                                        width: size.width,
                                        height: 172,
                                      );
                                    },
                                  ),
                                  loaded: (result) => StaggeredGrid.count(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 8,
                                    crossAxisSpacing: 8,
                                    children: [
                                      DashboardCard(
                                        bgColor: AppColors.containerPinkbg,
                                        iconBgColor: AppColors.containerPink,
                                        iconPath: '',
                                        icon: const Icon(
                                          Icons.scatter_plot_outlined,
                                          color: Colors.white,
                                        ),
                                        displayText:
                                            result?.totalSearches.toString() ??
                                            '0',
                                        title: 'Total Searches',
                                      ),
                                      DashboardCard(
                                        bgColor: AppColors.containerOrangebg,
                                        iconBgColor: AppColors.containerOrange,
                                        iconPath: '',
                                        icon: const Icon(
                                          Icons.error_outline,
                                          color: Colors.white,
                                        ),
                                        displayText:
                                            result?.searchesFailed.toString() ??
                                            '0',
                                        title: 'Searches Failed',
                                      ),
                                      DashboardCard(
                                        bgColor: AppColors.containerGreenbg,
                                        iconBgColor: AppColors.containerGreen,
                                        icon: const Icon(
                                          Icons.check_circle_outline,
                                          color: Colors.white,
                                        ),
                                        iconPath: '',
                                        displayText:
                                            result?.searchesPassed.toString() ??
                                            '0',
                                        title: 'Searches Passed',
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                      ),
                      // Positioned(
                      //   top: size.height * 0.82,
                      //   left: 15,
                      //   right: 15,
                      //   child: const Text(
                      //     'Stats',
                      //     style: TextStyle(
                      //       fontWeight: FontWeight.w600,
                      //       fontSize: AppSizes.fontSizeLg,
                      //     ),
                      //   ),
                      // ),
                      // Positioned(
                      //   top: size.height * 0.82,
                      //   left: 15,
                      //   right: 15,
                      //   child: const StatsPieChart(),
                      // ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
