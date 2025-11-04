import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'update_search_stats_cubit.freezed.dart';
part 'update_search_stats_state.dart';

class UpdateSearchStatsCubit extends Cubit<UpdateSearchStatsState> {
  UpdateSearchStatsCubit({
    required StatsRepository statsRepository,
    required HiveService hiveService,
  }) : super(const UpdateSearchStatsState.initial()) {
    _statsRepository = statsRepository;
    _hiveService = hiveService;
  }

  late StatsRepository _statsRepository;
  late HiveService _hiveService;

  Future<void> updateSearchStats({
    required int total,
    required int failed,
    required int passed,
  }) async {
    try {
      emit(const UpdateSearchStatsState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final isUpdated = await _statsRepository.updateSearchStats(
        userId: user.id!,
        total: total,
        failed: failed,
        passed: passed,
      );
      emit(UpdateSearchStatsState.loaded(isUpdated: isUpdated));
    } on PostgrestException catch (e) {
      emit(UpdateSearchStatsState.error(error: e.message));
    } on Exception catch (e) {
      emit(UpdateSearchStatsState.error(error: e.toString()));
    }
  }
}
