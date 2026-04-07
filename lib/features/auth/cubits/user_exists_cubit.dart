import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'user_exists_cubit.freezed.dart';
part 'user_exists_state.dart';

class UserExistsCubit extends Cubit<UserExistsState> {
  UserExistsCubit({
    required AuthRepository authRepository,
    required HiveService hiveService,
  }) : super(const UserExistsState.initial()) {
    _authRepository = authRepository;
    _hiveService = hiveService;
  }

  late AuthRepository _authRepository;
  late HiveService _hiveService;

  Future<void> checkUserExists() async {
    try {
      emit(const UserExistsState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final userExists = await _authRepository.checkUserExists(user.email!);
      emit(UserExistsState.loaded(userExists: userExists));
    } on PostgrestException catch (e) {
      emit(UserExistsState.error(error: e.message));
    } on Exception catch (e) {
      emit(UserExistsState.error(error: e.toString()));
    }
  }
}
