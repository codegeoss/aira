import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'login_user_cubit.freezed.dart';
part 'login_user_state.dart';

class LoginUserCubit extends Cubit<LoginUserState> {
  LoginUserCubit({
    required AuthRepository authRepository,
    required HiveService hiveService,
  }) : super(const LoginUserState.initial()) {
    _authRepository = authRepository;
    _hiveService = hiveService;
  }

  late AuthRepository _authRepository;
  late HiveService _hiveService;

  Future<void> loginUser({
    required String password,
  }) async {
    try {
      emit(const LoginUserState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final response = await _authRepository.signInWithEmailAndPassword(
        email: user.email!,
        password: password,
      );

      if (response.user != null && response.session != null) {
        _hiveService.persistUserDetails(
          userDetails: UserDto(
            id: response.user!.id,
            email: response.user!.email,
          ),
        );
      } else {
        emit(const LoginUserState.error(error: 'Something went wrong'));
      }

      emit(LoginUserState.loaded(response: response));
    } on AuthApiException catch (e) {
      emit(LoginUserState.error(error: e.message));
    } on Exception catch (e) {
      emit(LoginUserState.error(error: e.toString()));
    }
  }
}
