import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatefulWidget {
  const new({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    context.read<SwitchThemeCubit>().retrieveTheme();
    context.read<ChangeLanguageCubit>().retrieveLanguage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final currentFocus = FocusScope.of(context);

        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: BlocBuilder<ChangeLanguageCubit, ChangeLanguageState>(
        builder: (context, langState) {
          return BlocBuilder<SwitchThemeCubit, SwitchThemeState>(
            builder: (context, themeState) {
              return MaterialApp.router(
                theme: themeState.maybeWhen(
                  orElse: () => AppTheme.lightTheme,
                  loaded: (result) => switch (result) {
                    ThemeMode.light => AppTheme.lightTheme,
                    ThemeMode.dark => AppTheme.darkTheme,
                    _ => AppTheme.lightTheme,
                  },
                ),
                locale: langState.maybeWhen(
                  orElse: () => Locale(Language.english.toString()),
                  loaded: (locale) => Locale(locale.toString()),
                ),
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  ...GlobalMaterialLocalizations.delegates,
                ],
                supportedLocales: AppLocalizations.supportedLocales,
                debugShowCheckedModeBanner: false,
                routerConfig: locator<AppRouter>().config(),
              );
            },
          );
        },
      ),
    );
  }
}
