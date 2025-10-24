import 'dart:io';
import 'package:api_test/core/params/params.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/register_new_user.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUserUseCase registerUserUseCase;

  RegisterCubit({required this.registerUserUseCase}) : super(RegisterInitial());

  Future<void> register({
    required String email,
    required String username,
    required String password,
    required String passwordConfirmation,
    required File image,
  }) async {
    emit(RegisterLoading());

    // 1. بنحضر الـ Params
    final UserParams params = UserParams(
      email: email,
      username: username,
      password: password,
      passwordConfirmation: passwordConfirmation,
      image: image,
    );

    // 2. بنكلم الـ UseCase
    final failureOrUser = await registerUserUseCase(params);

    // 3. بنعالج النتيجة
    failureOrUser.fold(
      (failure) {
        // (Left) حالة الفشل
        emit(RegisterFailure(errorMessage: failure.errMessage));
      },
      (user) {
        // (Right) حالة النجاح
        emit(RegisterSuccess(userEntity: user));
      },
    );
  }
}
