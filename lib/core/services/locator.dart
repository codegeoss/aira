import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt locator = GetIt.instance;

void setUpLocator() {
  locator
    ..registerSingleton<HiveService>(HiveServiceImplementation())
    ..registerSingleton<AppRouter>(AppRouter())
    ..registerSingleton<NetworkUtil>(NetworkUtil())
    ..registerSingleton<GraphqlUtil>(GraphqlUtil())
    ..registerSingleton<SupabaseClient>(Supabase.instance.client)
    ..registerSingleton<AuthRepository>(
      AuthRepository(firebaseAuth: FirebaseAuth.instance),
    )
    ..registerSingleton(
      DashRepository(
        networkUtil: locator<NetworkUtil>(),
        graphqlUtil: locator<GraphqlUtil>(),
      ),
    )
    ..registerSingleton<MoreRepository>(
      MoreRepository(firebaseFirestore: FirebaseFirestore.instance),
    )
    ..registerSingleton<StatsRepository>(
      StatsRepository(firebaseFirestore: FirebaseFirestore.instance),
    );
}
