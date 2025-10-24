import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _now = DateTime.now();
  DateTime? dateRangeStart;
  DateTime? dateRangeEnd;

  @override
  void initState() {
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
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(height: 1540),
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
                          subtitle: Text(
                            'Denzel',
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                            maxLines: 1,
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
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 15,
                          ),
                          child: Container(
                            width: double.infinity,
                            height: 2,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 2.5,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 15,
                          ),
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 10,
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
                          ),
                        ),
                        const SizedBox(height: 2.5),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 15,
                          ),
                          child: Container(
                            width: double.infinity,
                            height: 2,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                            ),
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
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.fromLTRB(10, 20, 30, 0),
                            child: Text(
                              'Upgrade to premium to unlock more\nfeatures!',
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
                            padding: const EdgeInsets.fromLTRB(10, 0, 150, 0),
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
                const Positioned(
                  top: 400,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 15, right: 15),
                        child: Row(
                          children: [
                            DashboardCard(
                              bgColor: AppColors.containerPinkbg,
                              iconBgColor: AppColors.containerPink,
                              iconPath: '',
                              icon: Icon(
                                Icons.scatter_plot_outlined,
                                color: Colors.white,
                              ),

                              displayText: '0',
                              title: 'Total Searches',
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            DashboardCard(
                              bgColor: AppColors.containerOrangebg,
                              iconBgColor: AppColors.containerOrange,
                              iconPath: '',
                              icon: Icon(
                                Icons.error_outline,
                                color: Colors.white,
                              ),
                              displayText: '0',
                              title: 'Searches Failed',
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 15, right: 15),
                        child: Row(
                          children: [
                            DashboardCard(
                              bgColor: AppColors.containerGreenbg,
                              iconBgColor: AppColors.containerGreen,
                              icon: Icon(
                                Icons.check_circle_outline,
                                color: Colors.white,
                              ),
                              iconPath: '',

                              displayText: '0',
                              title: 'Searches Passed',
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            DashboardCard(
                              bgColor: AppColors.containerPurplebg,
                              iconBgColor: AppColors.containerPurple,
                              icon: Icon(
                                Icons.person_add_alt_1_outlined,
                                color: Colors.white,
                              ),
                              iconPath: '',
                              displayText: '0',
                              title: '---',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
