import 'package:api_test/feature/Auth/Register/domain/entity/otp_verfication_entity.dart';
import 'package:equatable/equatable.dart';

abstract class OtpState extends Equatable {
  const OtpState();
  @override
  List<Object> get props => [];
}

class OtpInitial extends OtpState {}

// حالة التحقق من الـ OTP
class OtpLoading extends OtpState {}

class OtpSuccess extends OtpState {
  final OtpVerificationEntity verificationEntity;
  const OtpSuccess({required this.verificationEntity});
  @override
  List<Object> get props => [verificationEntity];
}

class OtpFailure extends OtpState {
  final String errorMessage;
  const OtpFailure({required this.errorMessage});
  @override
  List<Object> get props => [errorMessage];
}

// (ممكن نضيف حالات لـ Resend OTP هنا برضه)
class ResendOtpLoading extends OtpState {}

class ResendOtpSuccess extends OtpState {}

class ResendOtpFailure extends OtpState {}
