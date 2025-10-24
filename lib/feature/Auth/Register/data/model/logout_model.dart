import 'package:api_test/feature/Auth/Register/domain/entity/logout_entity.dart'; // Ensure path

// Data model for the logout response
class LogoutModel extends LogoutEntity {
  const LogoutModel({
    required super.message,
    super.data,
    required super.status,
  });

  // Factory to create an instance from JSON
  factory LogoutModel.fromJson(Map<String, dynamic> json) {
    return LogoutModel(
      message: json['message'] as String? ?? 'Logged out', // Default message
      data: json['data'],
      status: json['status'] as String? ?? 'success', // Default status
    );
  }
}
