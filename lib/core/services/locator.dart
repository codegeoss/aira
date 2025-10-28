import 'package:aira/core/core.dart';
import 'package:aira/core/services/graphql_util.dart';
import 'package:aira/features/features.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt locator = GetIt.instance;

void setUpLocator() {
  locator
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
    );
}
