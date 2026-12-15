part of 'logout_user_cubit.dart';

@freezed
class LogoutUserState with _$LogoutUserState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded() = _Loaded;
  const factory error({required String error}) = _Error;
}
