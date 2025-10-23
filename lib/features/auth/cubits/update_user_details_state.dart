part of 'update_user_details_cubit.dart';

@freezed
class UpdateUserDetailsState with _$UpdateUserDetailsState {
  const factory UpdateUserDetailsState.initial() = _Initial;
  const factory UpdateUserDetailsState.loading() = _Loading;
  const factory UpdateUserDetailsState.loaded({required UserDto userDetails}) =
      _Loaded;
}
