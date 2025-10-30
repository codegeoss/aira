import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'fetch_animes_cubit.freezed.dart';
part 'fetch_animes_state.dart';

class FetchAnimesCubit extends Cubit<FetchAnimesState> {
  FetchAnimesCubit({
    required MoreRepository moreRepository,
    required HiveService hiveService,
  }) : super(const FetchAnimesState.initial()) {
    _moreRepository = moreRepository;
    _hiveService = hiveService;
  }

  late MoreRepository _moreRepository;
  late HiveService _hiveService;

  Future<void> fetchAnimes() async {
    try {
      emit(const FetchAnimesState.loading());
      final user = _hiveService.retrieveUserDetails()!;

      _moreRepository.fetchAnimes(user.id!).listen((animes) {
        _hiveService.persistAnime(anime: animes);
        emit(FetchAnimesState.loaded(animes: animes));
      });
    } on RealtimeSubscribeException catch (e) {
      emit(FetchAnimesState.error(error: e.status.name));
    } on PostgrestException catch (e) {
      emit(FetchAnimesState.error(error: e.message));
    } on Exception catch (e) {
      emit(FetchAnimesState.error(error: e.toString()));
    }
  }

  void searchAnime(String query) {
    final anime = _hiveService.retrieveAnime()!;
    if (query.isEmpty) {
      emit(FetchAnimesState.loaded(animes: anime));
      return;
    }

    if (anime.isNotEmpty) {
      final filteredAnime = anime.where((anime) {
        final name = anime.anilist.title.english!.toLowerCase();
        final q = query.toLowerCase();
        return name.contains(q);
      }).toList();

      emit(FetchAnimesState.loaded(animes: filteredAnime));
    }
  }
}
