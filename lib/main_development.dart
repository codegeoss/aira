import 'dart:async';
import 'dart:developer';

import 'package:aira/app/app.dart';
import 'package:aira/bootstrap.dart';
import 'package:aira/core/core.dart';
import 'package:aira/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      AiraConfig(
        values: AiraValues(
          urlScheme: 'https',
          restBaseDomain: 'api.trace.moe',
          graphBaseDomain: 'graphql.anilist.co',
          hiveBoxKey:
              'aira_development_${FunctionHelper.getSluggedBuildNumber()}}',
          hiveBoxEncryptionKey: '08jtPZ9dcazhwqXh/Nf6KmAjQ0LSePfKoRT6XsBATas=',
          buildFlavour: BuildFlavour.development,
        ),
      );

      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      await Supabase.initialize(
        url: 'https://jdtwtwggxoamjbmyqkhq.supabase.co',
        anonKey:
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZ'
            'iI6ImpkdHd0d2dneG9hbWpibXlxa2hxIiwicm9sZSI6ImFub24iLCJpYXQiOjE'
            '3NjEyNDQ3ODIsImV4cCI6MjA3NjgyMDc4Mn0.ZeCgVmEUHeA509TvQJK9zS1qS'
            'KO-L72Y9hciO1_yfuE',
      );

      await initHiveForFlutter();

      setUpLocator();

      await locator<HiveService>().initBoxes();

      Bloc.observer = AppBlocObserver();

      await GoogleFonts.pendingFonts([
        GoogleFonts.inter,
        GoogleFonts.roboto,
        GoogleFonts.epilogue,
      ]);

      runApp(
        MultiBlocProvider(
          providers: Singletons.registerCubits(),
          child: GraphQLProvider(
            client: ValueNotifier(locator<GraphqlUtil>().client),
            child: const App(),
          ),
        ),
      );
    },
    (error, stack) {
      if (kDebugMode) {
        log(error.toString(), stackTrace: stack);
      } else {
        FlutterError.onError = (errorDetails) {
          FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
        };

        PlatformDispatcher.instance.onError = (error, stack) {
          FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
          return true;
        };
      }
    },
  );
}
