import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'increment_stats_cubit.freezed.dart';
part 'increment_stats_state.dart';

class IncrementStatsCubit extends Cubit<IncrementStatsState> {
  IncrementStatsCubit({
    required StatsRepository statsRepository,
    required HiveService hiveService,
  }) : super(const IncrementStatsState.initial()) {
    _statsRepository = statsRepository;
    _hiveService = hiveService;
  }

  late final StatsRepository _statsRepository;
  late final HiveService _hiveService;

  Future<void> incrementStats({
    required bool isSuccess,
  }) async {
    try {
      emit(const IncrementStatsState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final isUpdated = await _statsRepository.incrementStats(
        userId: user.id!,
        isSuccess: isSuccess,
      );
      emit(IncrementStatsState.loaded(hasUpdated: isUpdated));
    } on PostgrestException catch (e) {
      emit(IncrementStatsState.error(error: e.message));
    } on RealtimeSubscribeException catch (e) {
      emit(IncrementStatsState.error(error: e.status.name));
    } on Exception catch (e) {
      emit(IncrementStatsState.error(error: e.toString()));
    }
  }
}
