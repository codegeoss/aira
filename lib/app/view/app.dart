import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/arb/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatefulWidget {
  const App({super.key});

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
                    UserTheme.light => AppTheme.lightTheme,
                    UserTheme.dark => AppTheme.darkTheme,
                    _ => AppTheme.lightTheme,
                  },
                ),
                locale: langState.maybeWhen(
                  orElse: () => Locale(Language.english.toString()),
                  loaded: (locale) =>
                      Locale(locale?.toString() ?? Language.english.toString()),
                ),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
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
