import 'package:equatable/equatable.dart';

// كلاس Params جديد عشان الـ UseCase
class VerifyOtpParams extends Equatable {
  final String email;
  final String otp;

  const VerifyOtpParams({required this.email, required this.otp});

  @override
  List<Object?> get props => [email, otp];
}
