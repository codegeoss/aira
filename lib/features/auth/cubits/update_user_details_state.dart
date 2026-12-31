part of 'update_user_details_cubit.dart';

@freezed
class UpdateUserDetailsState with _$UpdateUserDetailsState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required UserDto userDetails}) = _Loaded;
}
