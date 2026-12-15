part of 'forgot_password_cubit.dart';

@freezed
class ForgotPasswordState with _$ForgotPasswordState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded() = _Loaded;
  const factory error({required String error}) = _Error;
}
