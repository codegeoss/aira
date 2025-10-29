part of 'fetch_user_cubit.dart';

@freezed
class FetchUserState with _$FetchUserState {
  const factory FetchUserState.initial() = _Initial;
  const factory FetchUserState.loading() = _Loading;
  const factory FetchUserState.loaded({UserDto? response}) = _Loaded;
  const factory FetchUserState.error({required String error}) = _Error;
}
