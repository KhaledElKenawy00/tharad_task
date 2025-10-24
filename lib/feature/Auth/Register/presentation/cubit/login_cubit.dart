import 'package:api_test/core/params/login_params.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/login_user.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;
  // TODO: Add use cases for saving/getting credentials if implementing "Remember Me"

  LoginCubit({required this.loginUseCase}) : super(LoginInitial());

  void login({required String email, required String password}) async {
    emit(LoginLoading());
    final params = LoginParams(email: email, password: password);

    final failureOrSuccess = await loginUseCase(params);

    failureOrSuccess.fold(
      (failure) {
        emit(LoginFailure(errorMessage: failure.errMessage));
      },
      (loginEntity) {
        // TODO: Handle "Remember Me" logic here if needed
        // e.g., save credentials to local storage
        emit(LoginSuccess(loginEntity: loginEntity));
      },
    );
  }
}
