import 'dart:async';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/cupertino.dart';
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

  Future<void> refreshDash() async {
    await Future.wait([
      context.read<FetchAnimeCubit>().fetchAnime(),
      context.read<FetchSearchStatsCubit>().fetchSearchStats(),
    ]);
  }

  @override
  void initState() {
    unawaited(context.read<FetchUserCubit>().fetchUser());
    super.initState();
  }

  @override
  void dispose() {
    unawaited(context.read<FetchSearchStatsCubit>().close());
    unawaited(context.read<FetchAnimeCubit>().close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    return Scaffold(
      floatingActionButton: SizedBox(
        height: 75,
        width: 75,
        child: FloatingActionButton(
          backgroundColor: AppColors.customIndigo,
          elevation: 0,
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          onPressed: () => showModalBottomSheet<Widget>(
            context: context,
            isScrollControlled: true,
            builder: (context) => const Wrap(
              children: [
                ScanActionsSheet(),
              ],
            ),
          ),
          child: const Icon(
            CupertinoIcons.arrow_up_circle,
            size: 30,
          ),
        ).fancyEntrance(index: 5),
      ),
      body: BlocListener<FetchUserCubit, FetchUserState>(
        listener: (context, state) {
          unawaited(
            state.maybeWhen(
              orElse: () => null,
              loaded: (result) async {
                if (result != null) {
                  await refreshDash();
                }
              },
            ),
          );
        },
        child: LiquidPull(
          onRefresh: () async => context.read<FetchUserCubit>().fetchUser(),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(height: size.height * 1),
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
                                  decoration: BoxDecoration(
                                    color: context.isDarkMode
                                        ? Colors.grey.shade900
                                        : Colors.white,
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.person_outline_rounded,
                                      size: 32,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  '${l10n.hello},',
                                  softWrap: true,
                                  style:
                                      Theme.of(
                                        context,
                                      ).textTheme.labelLarge!.copyWith(
                                        color: context.isDarkMode
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                ),
                                subtitle:
                                    BlocBuilder<FetchUserCubit, FetchUserState>(
                                      builder: (context, state) {
                                        return state.maybeWhen(
                                          orElse: SizedBox.shrink,
                                          loading: () => Text(
                                            l10n.loading,
                                            style: TextStyle(
                                              color: context.isDarkMode
                                                  ? Colors.black
                                                  : Colors.white,
                                              fontSize: AppSizes.fontSizeMd,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          loaded: (result) {
                                            return Text(
                                              result?.username ?? '',
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleLarge!
                                                  .copyWith(
                                                    color: context.isDarkMode
                                                        ? Colors.black
                                                        : Colors.white,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                              maxLines: 1,
                                            );
                                          },
                                        );
                                      },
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
                                decoration: BoxDecoration(
                                  color: context.isDarkMode
                                      ? Colors.grey.shade900
                                      : Colors.white,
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
                                decoration: BoxDecoration(
                                  color: context.isDarkMode
                                      ? Colors.grey.shade900
                                      : Colors.white,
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
                                decoration: BoxDecoration(
                                  color: context.isDarkMode
                                      ? Colors.grey.shade900
                                      : Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ).fancyEntrance(),
                      ),
                      Positioned(
                        top: size.height * 0.2,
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
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    10,
                                    20,
                                    30,
                                    0,
                                  ),
                                  child: Text(
                                    l10n.upgradeToPremium,
                                    style: const TextStyle(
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
                                    child: Text(
                                      l10n.viewPremiumFeatures,
                                      maxLines: 2,
                                      softWrap: false,
                                      style: const TextStyle(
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
                        ).fancyEntrance(index: 1),
                      ),
                      Positioned(
                        top: size.height * 0.28,
                        left: 250,
                        right: 0,
                        child: Image.asset(
                          AssetsPath.bellIcon,
                          width: 100,
                          height: 100,
                        ).fancyEntrance(index: 2),
                      ),
                      Positioned(
                        top: size.height * 0.39,
                        left: 15,
                        right: size.width / 1.5,
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          width: 90,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.customIndigo,
                            borderRadius: BorderRadius.circular(
                              AppSizes.cardRadiusSm,
                            ),
                          ),
                          child: Text(
                            l10n.allTime,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ).fancyEntrance(index: 3),
                      ),
                      Positioned(
                        top: size.height * 0.45,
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
                                      loading: StatsLoadingSkeleton.new,
                                      loaded: (result) => StaggeredGrid.count(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 8,
                                        crossAxisSpacing: 8,
                                        children: [
                                          DashboardCard(
                                            bgColor: AppColors.containerPinkbg,
                                            iconBgColor:
                                                AppColors.containerPink,
                                            iconPath: '',
                                            icon: const Icon(
                                              Icons.scatter_plot_outlined,
                                              color: Colors.white,
                                            ),
                                            displayText:
                                                result?.totalSearches ?? 0,
                                            title: l10n.totalSearches,
                                          ),
                                          DashboardCard(
                                            bgColor:
                                                AppColors.containerOrangebg,
                                            iconBgColor:
                                                AppColors.containerOrange,
                                            iconPath: '',
                                            icon: const Icon(
                                              Icons.error_outline,
                                              color: Colors.white,
                                            ),
                                            displayText:
                                                result?.searchesFailed ?? 0,
                                            title: l10n.searchesFailed,
                                          ),
                                          DashboardCard(
                                            bgColor: AppColors.containerGreenbg,
                                            iconBgColor:
                                                AppColors.containerGreen,
                                            icon: const Icon(
                                              Icons.check_circle_outline,
                                              color: Colors.white,
                                            ),
                                            iconPath: '',
                                            displayText:
                                                result?.searchesPassed ?? 0,
                                            title: l10n.searchesPassed,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                )
                                .fancyEntrance(index: 4),
                      ),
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
