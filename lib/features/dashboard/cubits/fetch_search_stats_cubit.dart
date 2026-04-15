import 'dart:async';

import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'fetch_search_stats_cubit.freezed.dart';
part 'fetch_search_stats_state.dart';

class FetchSearchStatsCubit extends Cubit<FetchSearchStatsState> {
  FetchSearchStatsCubit({
    required StatsRepository statsRepository,
    required HiveService hiveService,
  }) : super(const FetchSearchStatsState.initial()) {
    _statsRepository = statsRepository;
    _hiveService = hiveService;
  }

  late StatsRepository _statsRepository;
  late HiveService _hiveService;
  StreamSubscription<SearchStatsDto?>? _statsSubscription;

  Future<void> fetchSearchStats() async {
    try {
      emit(const FetchSearchStatsState.loading());
      final user = _hiveService.retrieveUserDetails()!;

      await _statsSubscription?.cancel();
      _statsSubscription = _statsRepository
          .fetchSearchStats(userId: user.id!)
          .listen(
            (stats) {
              emit(FetchSearchStatsState.loaded(searchStats: stats));
            },
            onError: (dynamic e) {
              emit(
                FetchSearchStatsState.error(
                  error: e.toString(),
                ),
              );
            },
          );
    } on RealtimeSubscribeException catch (e) {
      emit(FetchSearchStatsState.error(error: e.status.name));
    } on PostgrestException catch (e) {
      emit(FetchSearchStatsState.error(error: e.message));
    } on Exception catch (e) {
      emit(FetchSearchStatsState.error(error: e.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _statsSubscription?.cancel();
    return super.close();
  }
}
