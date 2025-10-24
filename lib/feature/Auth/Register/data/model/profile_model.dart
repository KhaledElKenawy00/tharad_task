import 'package:api_test/feature/Auth/Register/domain/entity/profile_details_entity.dart'; // Ensure path is correct

// Data model extending the domain entity, adding fromJson factory
class ProfileDetailsModel extends ProfileDetailsEntity {
  const ProfileDetailsModel({
    required super.id,
    required super.username,
    required super.email,
    required super.image,
  });

  // Factory to create a model instance from a JSON map
  factory ProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProfileDetailsModel(
      id: json['id'] as int? ?? 0, // Handle potential null or wrong type
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }
}
