import 'package:api_test/feature/Auth/Register/domain/entity/update_profile_entity.dart'; // Ensure correct path
import 'package:equatable/equatable.dart';

// Defines the UI states for the profile update process
abstract class UpdateProfileState extends Equatable {
  const UpdateProfileState();
  @override
  List<Object> get props => [];
}

class UpdateProfileInitial extends UpdateProfileState {} // Before update starts

class UpdateProfileLoading
    extends UpdateProfileState {} // While API call is in progress

class UpdateProfileSuccess extends UpdateProfileState {
  // API call successful
  final UpdateProfileEntity updateEntity; // Holds success response data
  const UpdateProfileSuccess({required this.updateEntity});
  @override
  List<Object> get props => [updateEntity];
}

class UpdateProfileFailure extends UpdateProfileState {
  // API call failed
  final String errorMessage; // Holds error message
  const UpdateProfileFailure({required this.errorMessage});
  @override
  List<Object> get props => [errorMessage];
}
