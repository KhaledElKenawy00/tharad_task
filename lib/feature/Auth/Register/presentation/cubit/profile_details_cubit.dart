import 'package:api_test/feature/Auth/Register/domain/usecases/get_profile_details.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/profile_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Manages the state for the Profile Details screen
class ProfileDetailsCubit extends Cubit<ProfileDetailsState> {
  final GetProfileDetailsUseCase
  getProfileDetailsUseCase; // Depends on the use case

  ProfileDetailsCubit({required this.getProfileDetailsUseCase})
    : super(ProfileDetailsInitial());

  // Method called by the UI to fetch profile data
  void fetchProfileDetails() async {
    emit(ProfileDetailsLoading()); // Emit loading state
    final failureOrProfile =
        await getProfileDetailsUseCase(); // Execute use case

    // Handle the result (Either Failure or ProfileDetailsEntity)
    failureOrProfile.fold(
      (failure) => emit(
        ProfileDetailsFailure(errorMessage: failure.errMessage),
      ), // Emit failure state
      (profile) =>
          emit(ProfileDetailsSuccess(profile: profile)), // Emit success state
    );
  }
}
