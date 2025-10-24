import 'package:api_test/feature/Auth/Register/domain/usecases/logout.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/logout_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Manages state for the logout action
class LogoutCubit extends Cubit<LogoutState> {
  final LogoutUseCase logoutUseCase;

  LogoutCubit({required this.logoutUseCase}) : super(LogoutInitial());

  // Called by the UI's logout button
  void logout() async {
    emit(LogoutLoading()); // Show loading indicator
    final failureOrSuccess = await logoutUseCase(); // Execute use case

    // Update state based on result
    failureOrSuccess.fold(
      (failure) =>
          emit(LogoutFailure(errorMessage: failure.errMessage)), // Show error
      (success) =>
          emit(LogoutSuccess(logoutEntity: success)), // Indicate success
    );
  }
}
