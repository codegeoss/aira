part of 'fetch_user_cubit.dart';

@freezed
class FetchUserState with _$FetchUserState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({UserDto? response}) = _Loaded;
  const factory error({required String error}) = _Error;
}
