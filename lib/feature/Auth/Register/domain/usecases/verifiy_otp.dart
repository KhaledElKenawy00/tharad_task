import 'package:api_test/core/errors/failure.dart';
import 'package:api_test/core/params/verfiy_otp_params.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/otp_verfication_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/repoistorey/user_repoistorey.dart';
import 'package:dartz/dartz.dart';

// الـ UseCase الخاص بالتحقق من الـ OTP
class VerifyOtpUseCase {
  final UserRepository userRepository;

  VerifyOtpUseCase({required this.userRepository});

  Future<Either<Failure, OtpVerificationEntity>> call(
    VerifyOtpParams params,
  ) async {
    return await userRepository.verifyOtp(email: params.email, otp: params.otp);
  }
}
