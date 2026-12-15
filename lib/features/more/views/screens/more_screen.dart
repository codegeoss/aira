import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class MoreScreen extends StatelessWidget {
  const new({super.key});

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
        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 50),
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
                          Iconsax.user_copy,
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
                          Iconsax.edit_copy,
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
              leading: const Icon(Iconsax.bookmark_2_copy, size: 25),
              title: l10n.bookmarks,
              trailing: const Icon(Iconsax.arrow_right_3_copy, size: 20),
            ).fancyEntrance(index: 1),
            BlocBuilder<SwitchThemeCubit, SwitchThemeState>(
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: SizedBox.shrink,
                  loaded: (theme) => MenuOption(
                    onTap: () => SettingsMenuSheet.show(
                      context: context,
                      title: l10n.theme,
                      options: [
                        SettingsMenuOption(
                          label: l10n.lightMode,
                          icon: Iconsax.sun_copy,
                          selected: theme == ThemeMode.light,
                          onTap: () => context
                              .read<SwitchThemeCubit>()
                              .switchTheme(ThemeMode.light),
                        ),
                        SettingsMenuOption(
                          label: l10n.darkMode,
                          icon: Iconsax.moon_copy,
                          selected: theme == ThemeMode.dark,
                          onTap: () => context
                              .read<SwitchThemeCubit>()
                              .switchTheme(ThemeMode.dark),
                        ),
                      ],
                    ),
                    leading: const Icon(Iconsax.color_swatch_copy, size: 25),
                    title: l10n.theme,
                    trailing: const Icon(Iconsax.arrow_right_3_copy, size: 20),
                  ),
                );
              },
            ).fancyEntrance(index: 2),
            BlocBuilder<ChangeLanguageCubit, ChangeLanguageState>(
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: SizedBox.shrink,
                  loaded: (language) => MenuOption(
                    onTap: () => SettingsMenuSheet.show(
                      context: context,
                      title: l10n.language,
                      options: [
                        SettingsMenuOption(
                          label: l10n.english,
                          icon: Iconsax.translate_copy,
                          selected: language == Language.english,
                          onTap: () => context
                              .read<ChangeLanguageCubit>()
                              .changeLanguage(Language.english),
                        ),
                        SettingsMenuOption(
                          label: l10n.swahili,
                          icon: Iconsax.translate_copy,
                          selected: language == Language.swahili,
                          onTap: () => context
                              .read<ChangeLanguageCubit>()
                              .changeLanguage(Language.swahili),
                        ),
                      ],
                    ),
                    leading: const Icon(Iconsax.language_square_copy, size: 25),
                    title: l10n.language,
                    trailing: const Icon(Iconsax.arrow_right_3_copy, size: 20),
                  ),
                );
              },
            ).fancyEntrance(index: 3),
            MenuOption(
              onTap: () {},
              leading: const Icon(Iconsax.link_2_copy, size: 25),
              title: l10n.privacyPolicy,
              trailing: const Icon(Iconsax.arrow_right_3_copy, size: 20),
            ).fancyEntrance(index: 4),
            MenuOption(
              onTap: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const LogoutDialog(),
              ),
              leading: const Icon(Iconsax.logout_1_copy, size: 25),
              title: l10n.logout,
            ).fancyEntrance(index: 5),
            SizedBox(height: size.height * 0.04),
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
