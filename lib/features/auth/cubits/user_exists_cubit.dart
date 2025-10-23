import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_exists_cubit.freezed.dart';
part 'user_exists_state.dart';

class UserExistsCubit extends Cubit<UserExistsState> {
  UserExistsCubit({required AuthRepository authRepository})
    : super(const UserExistsState.initial()) {
    _authRepository = authRepository;
  }

  late AuthRepository _authRepository;

  Future<void> checkUserExists(String email) async {
    try {
      emit(const UserExistsState.loading());
      final userExists = await _authRepository.checkUserExists(email);
      emit(UserExistsState.loaded(userExists: userExists));
    } on Exception catch (e) {
      emit(UserExistsState.error(error: e.toString()));
    }
  }
}
