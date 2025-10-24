import 'package:api_test/core/params/update_profile_params.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/update_profile.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/update_profile_state.dart'; // Ensure correct path
import 'package:flutter_bloc/flutter_bloc.dart';

// Manages state for the profile update operation
class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  final UpdateProfileUseCase updateProfileUseCase; // Depends on the use case

  UpdateProfileCubit({required this.updateProfileUseCase})
    : super(UpdateProfileInitial());

  // Called by the UI's "Save Changes" button
  void updateUserProfile(UpdateProfileParams params) async {
    emit(UpdateProfileLoading()); // Show loading state
    final failureOrSuccess = await updateProfileUseCase(
      params,
    ); // Execute use case

    // Update state based on the result
    failureOrSuccess.fold(
      (failure) => emit(
        UpdateProfileFailure(errorMessage: failure.errMessage),
      ), // Show error
      (successEntity) => emit(
        UpdateProfileSuccess(updateEntity: successEntity),
      ), // Show success
    );
  }
}
