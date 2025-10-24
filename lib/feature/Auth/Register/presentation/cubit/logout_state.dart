import 'package:api_test/feature/Auth/Register/domain/entity/logout_entity.dart'; // Ensure path
import 'package:equatable/equatable.dart';

// Defines UI states for the logout process
abstract class LogoutState extends Equatable {
  const LogoutState();
  @override
  List<Object> get props => [];
}

class LogoutInitial extends LogoutState {} // Before logout starts

class LogoutLoading extends LogoutState {} // While logout is in progress

class LogoutSuccess extends LogoutState {
  // Logout successful
  final LogoutEntity logoutEntity;
  const LogoutSuccess({required this.logoutEntity});
  @override
  List<Object> get props => [logoutEntity];
}

class LogoutFailure extends LogoutState {
  // Logout failed
  final String errorMessage;
  const LogoutFailure({required this.errorMessage});
  @override
  List<Object> get props => [errorMessage];
}
