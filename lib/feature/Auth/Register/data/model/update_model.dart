import 'package:api_test/feature/Auth/Register/domain/entity/update_profile_entity.dart'; // Ensure path

// Model for the "data" part of the successful update response
class UpdateProfileDataModel extends UpdateProfileDataEntity {
  const UpdateProfileDataModel({
    required super.id,
    required super.username,
    required super.email,
    required super.image,
  });

  factory UpdateProfileDataModel.fromJson(Map<String, dynamic> json) {
    return UpdateProfileDataModel(
      id: json['id'] as int? ?? 0,
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }
}

// Model for the full successful update response
class UpdateProfileModel extends UpdateProfileEntity {
  // Need to explicitly pass the data model type to super
  const UpdateProfileModel({
    required super.message,
    required super.status,
    required UpdateProfileDataModel super.data,
  });

  factory UpdateProfileModel.fromJson(Map<String, dynamic> json) {
    return UpdateProfileModel(
      message: json['message'] as String? ?? '',
      status: json['status'] as String? ?? 'fail',
      // Parse the nested 'data' object using the specific data model
      data: UpdateProfileDataModel.fromJson(
        json['data'] ?? {},
      ), // Handle case where data might be null
    );
  }
}
