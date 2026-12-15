import 'package:aira/common/common.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_state.dart';
part 'forgot_password_cubit.freezed.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  new({required AuthRepository authRepository})
    : super(const ForgotPasswordState.initial()) {
    _authRepository = authRepository;
  }

  late AuthRepository _authRepository;

  Future<void> forgotPassword(String email) async {
    try {
      emit(const ForgotPasswordState.loading());
      await _authRepository.forgotPassword(email);
      emit(const ForgotPasswordState.loaded());
    } on FirebaseAuthException catch (e) {
      emit(ForgotPasswordState.error(error: e.message ?? ''));
    } on Exception catch (e) {
      emit(ForgotPasswordState.error(error: e.toString()));
    }
  }
}
