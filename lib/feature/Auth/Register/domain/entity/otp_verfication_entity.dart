import 'package:equatable/equatable.dart';

// ده الـ Entity اللي بيمثل الـ Response بتاعك
// {"message": "...", "data": null, "status": "success"}
class OtpVerificationEntity extends Equatable {
  final String message;
  final dynamic data; // (هو دايماً null بس بنخليه dynamic احتياطي)
  final String status;

  const OtpVerificationEntity({
    required this.message,
    this.data,
    required this.status,
  });

  @override
  List<Object?> get props => [message, data, status];
}
