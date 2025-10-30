import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'register_user_cubit.freezed.dart';
part 'register_user_state.dart';

class RegisterUserCubit extends Cubit<RegisterUserState> {
  RegisterUserCubit({
    required AuthRepository authRepository,
    required HiveService hiveService,
  }) : super(const RegisterUserState.initial()) {
    _authRepository = authRepository;
    _hiveService = hiveService;
  }

  late AuthRepository _authRepository;
  late HiveService _hiveService;

  Future<void> registerUser({
    required String password,
  }) async {
    try {
      emit(const RegisterUserState.loading());
      final user = _hiveService.retrieveUserDetails()!;
      final response = await _authRepository.signUpWithEmailAndPassword(
        username: user.username!,
        email: user.email!,
        password: password,
      );

      if (response.user != null && response.session != null) {
        _hiveService.persistUserDetails(
          userDetails: UserDto(
            id: response.user!.id,
            email: response.user!.email,
            username: user.username,
          ),
        );
      } else {
        emit(const RegisterUserState.error(error: 'Something went wrong'));
      }

      emit(RegisterUserState.loaded(response: response));
    } on AuthApiException catch (e) {
      emit(RegisterUserState.error(error: e.message));
    } on PostgrestException catch (e) {
      emit(RegisterUserState.error(error: e.message));
    } on Exception catch (e) {
      emit(RegisterUserState.error(error: e.toString()));
    }
  }
}
