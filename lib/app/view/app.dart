import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/arb/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    context.read<SwitchThemeCubit>().retrieveTheme();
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
      child: BlocBuilder<SwitchThemeCubit, SwitchThemeState>(
        builder: (context, state) {
          return MaterialApp.router(
            theme: state.maybeWhen(
              orElse: () => AppTheme.lightTheme,
              loaded: (result) => switch (result) {
                UserTheme.light => AppTheme.lightTheme,
                UserTheme.dark => AppTheme.darkTheme,
                null => AppTheme.lightTheme,
              },
            ),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              DefaultCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            debugShowCheckedModeBanner: false,
            routerConfig: locator<AppRouter>().config(),
          );
        },
      ),
    );
  }
}
