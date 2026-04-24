import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_anime_cubit.freezed.dart';
part 'search_anime_state.dart';

class SearchAnimeCubit extends Cubit<SearchAnimeState> {
  SearchAnimeCubit({required DashRepository dashRepository})
    : super(const SearchAnimeState.initial()) {
    _dashRepository = dashRepository;
  }

  late DashRepository _dashRepository;

  Future<void> searchAnime(String filePath) async {
    try {
      emit(const SearchAnimeState.loading());
      final response = await _dashRepository.searchAnime(filePath);
      emit(SearchAnimeState.loaded(response: response));
    } on Failure catch (e) {
      emit(SearchAnimeState.error(error: e.message));
    } on Exception catch (e) {
      emit(SearchAnimeState.error(error: e.toString()));
    }
  }
}
