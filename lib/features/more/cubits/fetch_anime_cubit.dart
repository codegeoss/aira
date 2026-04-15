import 'dart:async';

import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'fetch_anime_cubit.freezed.dart';
part 'fetch_anime_state.dart';

class FetchAnimeCubit extends Cubit<FetchAnimeState> {
  FetchAnimeCubit({
    required MoreRepository moreRepository,
    required HiveService hiveService,
  }) : super(const FetchAnimeState.initial()) {
    _moreRepository = moreRepository;
    _hiveService = hiveService;
  }

  late MoreRepository _moreRepository;
  late HiveService _hiveService;
  StreamSubscription<List<TraceMoeResultDto>>? _animeSubscription;

  Future<void> fetchAnime() async {
    try {
      emit(const FetchAnimeState.loading());
      final user = _hiveService.retrieveUserDetails()!;

      await _animeSubscription?.cancel();
      _animeSubscription = _moreRepository
          .fetchAnime(user.id!)
          .listen(
            (anime) {
              _hiveService.persistAnime(anime: anime);
              emit(FetchAnimeState.loaded(animes: anime));
            },
            onError: (dynamic e) {
              emit(FetchAnimeState.error(error: e.toString()));
            },
          );
    } on RealtimeSubscribeException catch (e) {
      emit(FetchAnimeState.error(error: e.status.name));
    } on PostgrestException catch (e) {
      emit(FetchAnimeState.error(error: e.message));
    } on Exception catch (e) {
      emit(FetchAnimeState.error(error: e.toString()));
    }
  }

  void searchAnime(String query) {
    final anime = _hiveService.retrieveAnime()!;
    if (query.isEmpty) {
      emit(FetchAnimeState.loaded(animes: anime));
      return;
    }

    if (anime.isNotEmpty) {
      final filteredAnime = anime.where((anime) {
        final name = anime.anilist.title.english!.toLowerCase();
        final q = query.toLowerCase();
        return name.contains(q);
      }).toList();

      emit(FetchAnimeState.loaded(animes: filteredAnime));
    }
  }

  @override
  Future<void> close() async {
    await _animeSubscription?.cancel();
    return super.close();
  }
}
