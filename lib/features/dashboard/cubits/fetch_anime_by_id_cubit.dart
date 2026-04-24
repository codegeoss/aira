import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fetch_anime_by_id_cubit.freezed.dart';
part 'fetch_anime_by_id_state.dart';

class FetchAnimeByIdCubit extends Cubit<FetchAnimeByIdState> {
  FetchAnimeByIdCubit({required DashRepository dashRepository})
    : super(const FetchAnimeByIdState.initial()) {
    _dashRepository = dashRepository;
  }

  late DashRepository _dashRepository;

  Future<void> fetchAnimeById(int id) async {
    try {
      emit(const FetchAnimeByIdState.loading());
      final response = await _dashRepository.fetchAnimeById(id);
      emit(FetchAnimeByIdState.loaded(response: response));
    } on Failure catch (e) {
      emit(FetchAnimeByIdState.error(error: e.message));
    } on Exception catch (e) {
      emit(FetchAnimeByIdState.error(error: e.toString()));
    }
  }
}
