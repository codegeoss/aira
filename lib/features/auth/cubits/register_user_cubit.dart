import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'register_user_cubit.freezed.dart';
part 'register_user_state.dart';

class RegisterUserCubit extends Cubit<RegisterUserState> {
  RegisterUserCubit({required AuthRepository authRepository})
    : super(const RegisterUserState.initial()) {
    _authRepository = authRepository;
  }

  late AuthRepository _authRepository;

  Future<void> registerUser({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      emit(const RegisterUserState.loading());
      final response = await _authRepository.signUpWithEmailAndPassword(
        username: username,
        email: email,
        password: password,
      );
      emit(RegisterUserState.loaded(response: response));
    } on Exception catch (e) {
      emit(RegisterUserState.error(error: e.toString()));
    }
  }
}
