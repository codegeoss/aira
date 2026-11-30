part of 'register_user_cubit.dart';

@freezed
class RegisterUserState with _$RegisterUserState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required AuthResponse response}) = _Loaded;
  const factory error({required String error}) = _Error;
}
