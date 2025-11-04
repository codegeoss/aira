import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'save_anime_cubit.freezed.dart';
part 'save_anime_state.dart';

class SaveAnimeCubit extends Cubit<SaveAnimeState> {
  SaveAnimeCubit({
    required MoreRepository moreRepository,
    required HiveService hiveService,
  }) : super(const SaveAnimeState.initial()) {
    _moreRepository = moreRepository;
    _hiveService = hiveService;
  }

  late MoreRepository _moreRepository;
  late HiveService _hiveService;

  Future<void> saveAnime({
    required String image,
    required TraceMoeResultDto media,
  }) async {
    try {
      emit(const SaveAnimeState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final isSaved = await _moreRepository.saveAnime(
        userId: user.id!,
        image: image,
        result: media,
      );
      emit(SaveAnimeState.loaded(isSaved: isSaved));
    } on PostgrestException catch (e) {
      emit(SaveAnimeState.error(error: e.message));
    } on Exception catch (e) {
      emit(SaveAnimeState.error(error: e.toString()));
    }
  }
}
