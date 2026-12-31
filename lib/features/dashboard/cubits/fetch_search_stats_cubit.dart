import 'dart:async';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fetch_search_stats_cubit.freezed.dart';
part 'fetch_search_stats_state.dart';

class FetchSearchStatsCubit extends Cubit<FetchSearchStatsState> {
  new({
    required StatsRepository statsRepository,
    required HiveService hiveService,
  }) : super(const FetchSearchStatsState.initial()) {
    _statsRepository = statsRepository;
    _hiveService = hiveService;
  }

  late StatsRepository _statsRepository;
  late HiveService _hiveService;

  Future<void> fetchSearchStats() async {
    try {
      emit(const FetchSearchStatsState.loading());
      final user = _hiveService.retrieveUserDetails()!;

      _statsRepository
          .fetchSearchStats(userId: user.id!)
          .listen(
            (stats) {
              emit(FetchSearchStatsState.loaded(searchStats: stats));
            },
            onError: (dynamic e) {
              emit(FetchSearchStatsState.error(error: e.toString()));
            },
          );
    } on FirebaseException catch (e) {
      emit(FetchSearchStatsState.error(error: e.message ?? ''));
    } on Exception catch (e) {
      emit(FetchSearchStatsState.error(error: e.toString()));
    }
  }
}
