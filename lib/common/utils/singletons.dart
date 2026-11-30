import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Singletons {
  static List<BlocProvider> registerCubits() => [
    BlocProvider<LoginUserCubit>(
      create: (context) => LoginUserCubit(
        authRepository: locator<AuthRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<RegisterUserCubit>(
      create: (context) => RegisterUserCubit(
        authRepository: locator<AuthRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<LogoutUserCubit>(
      create: (context) =>
          LogoutUserCubit(authRepository: locator<AuthRepository>()),
    ),
    BlocProvider<UserExistsCubit>(
      create: (context) => UserExistsCubit(
        authRepository: locator<AuthRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<UpdateUserDetailsCubit>(
      create: (context) =>
          UpdateUserDetailsCubit(hiveService: locator<HiveService>()),
    ),
    BlocProvider<SearchAnimeCubit>(
      create: (context) =>
          SearchAnimeCubit(dashRepository: locator<DashRepository>()),
    ),
    BlocProvider<FetchAnimeByIdCubit>(
      create: (context) =>
          FetchAnimeByIdCubit(dashRepository: locator<DashRepository>()),
    ),
    BlocProvider<FetchUserCubit>(
      create: (context) => FetchUserCubit(
        moreRepository: locator<MoreRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<FetchAnimeCubit>(
      create: (context) => FetchAnimeCubit(
        moreRepository: locator<MoreRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<SaveAnimeCubit>(
      create: (context) => SaveAnimeCubit(
        moreRepository: locator<MoreRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<FetchSearchStatsCubit>(
      create: (context) => FetchSearchStatsCubit(
        statsRepository: locator<StatsRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<IncrementStatsCubit>(
      create: (context) => IncrementStatsCubit(
        statsRepository: locator<StatsRepository>(),
        hiveService: locator<HiveService>(),
      ),
    ),
    BlocProvider<SwitchThemeCubit>(
      create: (context) =>
          SwitchThemeCubit(hiveService: locator<HiveService>()),
    ),
    BlocProvider<ChangeLanguageCubit>(
      create: (context) =>
          ChangeLanguageCubit(hiveService: locator<HiveService>()),
    ),
  ];
}
