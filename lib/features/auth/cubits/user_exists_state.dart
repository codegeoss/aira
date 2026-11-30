part of 'user_exists_cubit.dart';

@freezed
class UserExistsState with _$UserExistsState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required bool userExists}) = _Loaded;
  const factory error({required String error}) = _Error;
}
