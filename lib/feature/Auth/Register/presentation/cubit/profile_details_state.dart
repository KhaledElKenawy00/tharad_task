import 'package:api_test/feature/Auth/Register/domain/entity/profile_details_entity.dart'; // Ensure path is correct
import 'package:equatable/equatable.dart';

// Defines the possible states for the Profile Details UI
abstract class ProfileDetailsState extends Equatable {
  const ProfileDetailsState();
  @override
  List<Object> get props => [];
}

// Initial state before loading
class ProfileDetailsInitial extends ProfileDetailsState {}

// State while data is being fetched
class ProfileDetailsLoading extends ProfileDetailsState {}

// State when data is successfully loaded
class ProfileDetailsSuccess extends ProfileDetailsState {
  final ProfileDetailsEntity profile; // Holds the fetched profile data
  const ProfileDetailsSuccess({required this.profile});
  @override
  List<Object> get props => [profile];
}

// State when an error occurs during fetching
class ProfileDetailsFailure extends ProfileDetailsState {
  final String errorMessage; // Holds the error message to display
  const ProfileDetailsFailure({required this.errorMessage});
  @override
  List<Object> get props => [errorMessage];
}
