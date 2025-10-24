import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_user_details_cubit.freezed.dart';
part 'update_user_details_state.dart';

class UpdateUserDetailsCubit extends Cubit<UpdateUserDetailsState> {
  UpdateUserDetailsCubit({required HiveService hiveService})
    : super(const UpdateUserDetailsState.initial()) {
    _hiveService = hiveService;
  }

  late HiveService _hiveService;

  void retrieveUserDetails() {
    final storedUserDetails = _hiveService.retrieveUserDetails()!;
    emit(UpdateUserDetailsState.loaded(userDetails: storedUserDetails));
  }

  void updateUserDetails({required UserDto userDetails}) {
    emit(const UpdateUserDetailsState.loading());
    _hiveService.persistUserDetails(userDetails: userDetails);
    final storedUserDetails = _hiveService.retrieveUserDetails()!;
    emit(UpdateUserDetailsState.loaded(userDetails: storedUserDetails));
  }

  void addEmail(String email) {
    emit(const UpdateUserDetailsState.loading());
    final storedUserDetails = _hiveService.retrieveUserDetails()!;
    updateUserDetails(userDetails: storedUserDetails.copyWith(email: email));
  }

  void addUsernameEmail({required String name, required String email}) {
    emit(const UpdateUserDetailsState.loading());
    final storedUserDetails = _hiveService.retrieveUserDetails()!;
    updateUserDetails(
      userDetails: storedUserDetails.copyWith(username: name, email: email),
    );
  }
}
