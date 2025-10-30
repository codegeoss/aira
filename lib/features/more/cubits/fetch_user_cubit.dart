import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'fetch_user_cubit.freezed.dart';
part 'fetch_user_state.dart';

class FetchUserCubit extends Cubit<FetchUserState> {
  FetchUserCubit({
    required MoreRepository moreRepository,
    required HiveService hiveService,
  }) : super(const FetchUserState.initial()) {
    _moreRepository = moreRepository;
    _hiveService = hiveService;
  }

  late MoreRepository _moreRepository;
  late HiveService _hiveService;

  Future<void> fetchUser() async {
    try {
      emit(const FetchUserState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final response = await _moreRepository.fetchUser(user.id!);

      if (response != null) {
        _hiveService.persistUserDetails(userDetails: response);
      }

      emit(FetchUserState.loaded(response: response));
    } on RealtimeSubscribeException catch (e) {
      emit(FetchUserState.error(error: e.status.name));
    } on PostgrestException catch (e) {
      emit(FetchUserState.error(error: e.message));
    } on Exception catch (e) {
      emit(FetchUserState.error(error: e.toString()));
    }
  }
}
