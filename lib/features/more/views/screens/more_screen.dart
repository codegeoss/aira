import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hive_ce_flutter/adapters.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({
    super.key,
  });

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MainAppBar(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              'More',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(
          left: 10,
          right: 10,
          top: 10,
          bottom: 50,
        ),
        child: Column(
          children: [
            Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 80,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: const BoxDecoration(
                    color: AppColors.containerOrangebg,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: GestureDetector(
                    onTap: () {},
                    child: Center(
                      child: ValueListenableBuilder(
                        valueListenable: Hive.box<dynamic>(
                          AiraConfig.instance!.values.hiveBoxKey,
                        ).listenable(),
                        builder: (context, _, _) {
                          final activeBusiness = locator<HiveService>()
                              .retrieveUserDetails();
                          return ListTile(
                            leading: const Icon(
                              Icons.person_outline_rounded,
                              color: AppColors.darkColor,
                              size: 28,
                            ),
                            title: Text(
                              activeBusiness?.username ?? 'Test',
                              style: Theme.of(context).textTheme.displayMedium!
                                  .copyWith(
                                    color: AppColors.darkColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                            ),
                            subtitle: Text(
                              activeBusiness?.email ?? '',
                              style: Theme.of(context).textTheme.displayMedium!
                                  .copyWith(
                                    color: AppColors.darkGray,
                                    fontSize: 14,
                                  ),
                            ),
                            trailing: const Icon(
                              Icons.edit,
                              color: AppColors.customIndigo,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                MenuOption(
                  onTap: () {},
                  leading: const SizedBox(
                    height: 24,
                    width: 24,
                    child: FaIcon(
                      FontAwesomeIcons.themeco,
                    ),
                  ),
                  title: 'Theme',
                ),
                MenuOption(
                  onTap: () {},
                  leading: const SizedBox(
                    height: 24,
                    width: 24,
                    child: FaIcon(
                      FontAwesomeIcons.language,
                    ),
                  ),
                  title: 'Language',
                ),
                MenuOption(
                  onTap: () {},
                  leading: const SizedBox(
                    height: 24,
                    width: 24,
                    child: FaIcon(
                      FontAwesomeIcons.link,
                    ),
                  ),
                  title: 'Privacy Policy',
                ),
                MenuOption(
                  onTap: () {},
                  leading: const SizedBox(
                    height: 24,
                    width: 24,
                    child: FaIcon(
                      FontAwesomeIcons.arrowRightFromBracket,
                    ),
                  ),
                  title: 'Logout',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
