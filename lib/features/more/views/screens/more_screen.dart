import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:pull_down_button/pull_down_button.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    return Scaffold(
      appBar: MainAppBar(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              l10n.more,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: context.isDarkMode ? Colors.black : Colors.white,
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
          bottom: 50,
        ),
        child: Column(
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
            ).fancyEntrance(),
            MenuOption(
              onTap: () =>
                  GoRouter.of(context).pushNamed(AppRouter.bookmarksRoute),
              leading: const Icon(
                Icons.bookmark_border_outlined,
                size: 30,
              ),
              title: l10n.bookmarks,
              trailing: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 20,
              ),
            ).fancyEntrance(index: 1),
            BlocBuilder<SwitchThemeCubit, SwitchThemeState>(
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: SizedBox.shrink,
                  loaded: (result) {
                    final theme = result ?? UserTheme.light;

                    return MenuOption(
                      onTap: () => showPullDownMenu(
                        context: context,
                        position: Rect.fromCenter(
                          center: Offset(size.width / 1, size.width / 1.25),
                          width: 0,
                          height: 0,
                        ),
                        items: [
                          PullDownMenuItem.selectable(
                            onTap: () =>
                                context.read<SwitchThemeCubit>().switchTheme(
                                  UserTheme.light,
                                ),
                            selected: theme == UserTheme.light,
                            title: l10n.lightMode,
                            icon: Icons.light_mode_outlined,
                          ),
                          PullDownMenuItem.selectable(
                            onTap: () =>
                                context.read<SwitchThemeCubit>().switchTheme(
                                  UserTheme.dark,
                                ),
                            selected: theme == UserTheme.dark,
                            title: l10n.darkMode,
                            icon: Icons.dark_mode_outlined,
                          ),
                        ],
                      ),
                      leading: const Icon(
                        Icons.invert_colors_on_outlined,
                        size: 30,
                      ),
                      title: l10n.theme,
                      trailing: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 20,
                      ),
                    );
                  },
                );
              },
            ).fancyEntrance(index: 2),
            BlocBuilder<ChangeLanguageCubit, ChangeLanguageState>(
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: SizedBox.shrink,
                  loaded: (result) {
                    final language = result ?? Language.english;

                    return MenuOption(
                      onTap: () => showPullDownMenu(
                        context: context,
                        position: Rect.fromCenter(
                          center: Offset(size.width / 1, size.width / 1.025),
                          width: 0,
                          height: 0,
                        ),
                        items: [
                          PullDownMenuItem.selectable(
                            onTap: () => context
                                .read<ChangeLanguageCubit>()
                                .changeLanguage(Language.english),
                            selected: language == Language.english,
                            title: l10n.english,
                            icon: Icons.translate_outlined,
                          ),
                          PullDownMenuItem.selectable(
                            onTap: () => context
                                .read<ChangeLanguageCubit>()
                                .changeLanguage(Language.swahili),
                            selected: language == Language.swahili,
                            title: l10n.swahili,
                            icon: Icons.translate_outlined,
                          ),
                        ],
                      ),
                      leading: const Icon(
                        Icons.language_outlined,
                        size: 30,
                      ),
                      title: l10n.language,
                      trailing: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 20,
                      ),
                    );
                  },
                );
              },
            ).fancyEntrance(index: 3),
            MenuOption(
              onTap: () {},
              leading: const Icon(
                Icons.link_outlined,
                size: 30,
              ),
              title: l10n.privacyPolicy,
              trailing: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 20,
              ),
            ).fancyEntrance(index: 4),
            MenuOption(
              onTap: () => showModalBottomSheet<Widget>(
                context: context,
                isScrollControlled: true,
                builder: (context) => const Wrap(
                  children: [
                    LogoutDialog(),
                  ],
                ),
              ),
              leading: const Icon(
                Icons.logout_outlined,
                size: 30,
              ),
              title: l10n.logout,
            ).fancyEntrance(index: 5),
            SizedBox(
              height: size.height * 0.04,
            ),
            Text(
              '${l10n.version} ${CommonHelper.fetchAppVersion()}',
              style: const TextStyle(
                color: AppColors.customIndigo,
                fontSize: 15,
              ),
            ).fancyEntrance(index: 6),
          ],
        ),
      ),
    );
  }
}
