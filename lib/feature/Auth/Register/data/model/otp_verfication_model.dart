import 'package:api_test/feature/Auth/Register/domain/entity/otp_verfication_entity.dart';

class OtpVerificationModel extends OtpVerificationEntity {
  const OtpVerificationModel({
    required super.message,
    super.data,
    required super.status,
  });

  factory OtpVerificationModel.fromJson(Map<String, dynamic> json) {
    return OtpVerificationModel(
      message: json['message'],
      data: json['data'],
      status: json['status'],
    );
  }
}
