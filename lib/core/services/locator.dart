import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt locator = GetIt.instance;

void setUpLocator() {
  locator
    ..registerSingleton<AppRouter>(AppRouter())
    ..registerSingleton<NetworkUtil>(NetworkUtil())
    ..registerSingleton<GraphqlUtil>(GraphqlUtil())
    ..registerSingleton<HiveService>(
      HiveServiceImplementation(),
    )
    ..registerSingleton<AuthRepository>(
      AuthRepository(supabase: Supabase.instance.client),
    )
    ..registerSingleton(
      DashRepository(
        networkUtil: locator<NetworkUtil>(),
        graphqlUtil: locator<GraphqlUtil>(),
      ),
    )
    ..registerSingleton<MoreRepository>(
      MoreRepository(supabase: Supabase.instance.client),
    )
    ..registerSingleton<StatsRepository>(
      StatsRepository(supabase: Supabase.instance.client),
    );
}
