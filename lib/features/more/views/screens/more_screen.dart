import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/versioning/build_version.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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
    final size = MediaQuery.sizeOf(context);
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
                  decoration: BoxDecoration(
                    color: AppColors.containerOrangebg,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    border: Border.all(color: AppColors.customGrey),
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
                              activeBusiness?.username ?? '',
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
                  onTap: () =>
                      GoRouter.of(context).pushNamed(AppRouter.bookmarksRoute),
                  leading: const Icon(
                    Icons.bookmark_border_outlined,
                    size: 30,
                  ),
                  title: 'Bookmarks',
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 20,
                  ),
                ),
                MenuOption(
                  onTap: () {},
                  leading: const Icon(
                    Icons.dark_mode_outlined,
                    size: 30,
                  ),
                  title: 'Theme',
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 20,
                  ),
                ),
                MenuOption(
                  onTap: () {},
                  leading: const Icon(
                    Icons.language_outlined,
                    size: 30,
                  ),
                  title: 'Language',
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 20,
                  ),
                ),
                MenuOption(
                  onTap: () {},
                  leading: const Icon(
                    Icons.link_outlined,
                    size: 30,
                  ),
                  title: 'Privacy Policy',
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 20,
                  ),
                ),
                MenuOption(
                  onTap: () {},
                  leading: const Icon(
                    Icons.logout_outlined,
                    size: 30,
                  ),
                  title: 'Logout',
                ),
                SizedBox(
                  height: size.height * 0.04,
                ),
                const Text(
                  'Version $packageVersion',
                  style: TextStyle(
                    color: AppColors.customIndigo,
                    fontSize: 15,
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
