import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt locator = GetIt.instance;

void setUpLocator() {
  locator
    ..registerSingleton<HiveService>(
      HiveServiceImplementation(),
    )
    ..registerSingleton<AppRouter>(AppRouter())
    ..registerSingleton<NetworkUtil>(NetworkUtil())
    ..registerSingleton<GraphqlUtil>(GraphqlUtil())
    ..registerSingleton<SupabaseClient>(Supabase.instance.client)
    ..registerSingleton<AuthRepository>(
      AuthRepository(supabase: locator<SupabaseClient>()),
    )
    ..registerSingleton(
      DashRepository(
        networkUtil: locator<NetworkUtil>(),
        graphqlUtil: locator<GraphqlUtil>(),
      ),
    )
    ..registerSingleton<MoreRepository>(
      MoreRepository(supabase: locator<SupabaseClient>()),
    )
    ..registerSingleton<StatsRepository>(
      StatsRepository(supabase: locator<SupabaseClient>()),
    );
}
