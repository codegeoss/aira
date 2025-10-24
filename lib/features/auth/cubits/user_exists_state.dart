part of 'user_exists_cubit.dart';

@freezed
class UserExistsState with _$UserExistsState {
  const factory UserExistsState.initial() = _Initial;
  const factory UserExistsState.loading() = _Loading;
  const factory UserExistsState.loaded({required bool userExists}) = _Loaded;
  const factory UserExistsState.error({required String error}) = _Error;
}
