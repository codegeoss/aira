part of 'login_user_cubit.dart';

@freezed
class LoginUserState with _$LoginUserState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required AuthResponse response}) = _Loaded;
  const factory error({required String error}) = _Error;
}
