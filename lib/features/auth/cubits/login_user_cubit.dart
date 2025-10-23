import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'login_user_cubit.freezed.dart';
part 'login_user_state.dart';

class LoginUserCubit extends Cubit<LoginUserState> {
  LoginUserCubit({required AuthRepository authRepository})
    : super(const LoginUserState.initial()) {
    _authRepository = authRepository;
  }

  late AuthRepository _authRepository;

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      emit(const LoginUserState.loading());
      final response = await _authRepository.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(LoginUserState.loaded(response: response));
    } on Exception catch (e) {
      emit(LoginUserState.error(error: e.toString()));
    }
  }
}
