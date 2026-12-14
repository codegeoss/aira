import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_user_cubit.freezed.dart';
part 'login_user_state.dart';

class LoginUserCubit extends Cubit<LoginUserState> {
  new({
    required AuthRepository authRepository,
    required HiveService hiveService,
  }) : super(const LoginUserState.initial()) {
    _authRepository = authRepository;
    _hiveService = hiveService;
  }

  late AuthRepository _authRepository;
  late HiveService _hiveService;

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

      if (response != null) {
        _hiveService.persistUserDetails(
          userDetails: UserDto(
            id: response.uid,
            email: email,
            username: response.displayName,
          ),
        );

        emit(LoginUserState.loaded(user: response));
      } else {
        emit(const LoginUserState.error(error: 'Something went wrong'));
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginUserState.error(error: e.message ?? ''));
    } on Exception catch (e) {
      emit(LoginUserState.error(error: e.toString()));
    }
  }
}
