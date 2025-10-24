import 'package:api_test/core/params/verfiy_otp_params.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/verifiy_otp.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/otp_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpCubit extends Cubit<OtpState> {
  final VerifyOtpUseCase verifyOtpUseCase;
  // (TODO: ضيف الـ UseCase بتاع Resend OTP هنا)
  // final ResendOtpUseCase resendOtpUseCase;

  OtpCubit({
    required this.verifyOtpUseCase,
    // required this.resendOtpUseCase,
  }) : super(OtpInitial());

  // الدالة اللي الـ UI هيكلمها
  Future<void> verifyOtp({required String email, required String otp}) async {
    emit(OtpLoading());
    final params = VerifyOtpParams(email: email, otp: otp);

    final failureOrSuccess = await verifyOtpUseCase(params);

    failureOrSuccess.fold(
      (failure) {
        emit(
          OtpFailure(errorMessage: failure.errMessage),
        ); // e.g., "Invalid OTP"
      },
      (success) {
        emit(OtpSuccess(verificationEntity: success)); // e.g., "OTP verified"
      },
    );
  }

  // (TODO: اعمل دالة الـ Resend OTP هنا)
  // Future<void> resendOtp({required String email}) async { ... }
}
