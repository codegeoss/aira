import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_user_cubit.freezed.dart';
part 'register_user_state.dart';

class RegisterUserCubit extends Cubit<RegisterUserState> {
  new({
    required AuthRepository authRepository,
    required HiveService hiveService,
  }) : super(const RegisterUserState.initial()) {
    _authRepository = authRepository;
    _hiveService = hiveService;
  }

  late AuthRepository _authRepository;
  late HiveService _hiveService;

  Future<void> registerUser({required String password}) async {
    try {
      emit(const RegisterUserState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final response = await _authRepository.signUpWithEmailAndPassword(
        username: user.username!,
        email: user.email!,
        password: password,
      );

      if (response != null) {
        _hiveService.persistUserDetails(
          userDetails: UserDto(
            id: response.uid,
            email: response.email,
            username: response.displayName,
          ),
        );
      } else {
        emit(const RegisterUserState.error(error: 'Something went wrong'));
      }

      emit(RegisterUserState.loaded(user: response));
    } on FirebaseAuthException catch (e) {
      emit(RegisterUserState.error(error: e.message ?? ''));
    } on Exception catch (e) {
      emit(RegisterUserState.error(error: e.toString()));
    }
  }
}
