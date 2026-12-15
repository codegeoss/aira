import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final GetIt locator = GetIt.instance;

void setUpLocator() {
  locator
    ..registerSingleton<HiveService>(HiveServiceImplementation())
    ..registerSingleton<AppRouter>(AppRouter())
    ..registerSingleton<NetworkUtil>(NetworkUtil())
    ..registerSingleton<GraphqlUtil>(GraphqlUtil())
    ..registerSingleton<AuthRepository>(
      AuthRepositoryImpl(firebaseAuth: FirebaseAuth.instance),
    )
    ..registerSingleton<DashRepository>(
      DashRepositoryImpl(
        networkUtil: locator<NetworkUtil>(),
        graphqlUtil: locator<GraphqlUtil>(),
      ),
    )
    ..registerSingleton<MoreRepository>(
      MoreRepositoryImpl(firebaseFirestore: FirebaseFirestore.instance),
    )
    ..registerSingleton<StatsRepository>(
      StatsRepositoryImpl(firebaseFirestore: FirebaseFirestore.instance),
    );
}
