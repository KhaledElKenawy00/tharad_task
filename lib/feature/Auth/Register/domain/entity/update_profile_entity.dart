import 'package:equatable/equatable.dart';

// Represents the "data" object in the successful update response
class UpdateProfileDataEntity extends Equatable {
  final int id;
  final String username;
  final String email;
  final String image;

  const UpdateProfileDataEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.image,
  });
  @override
  List<Object?> get props => [id, username, email, image];
}

// Represents the full successful update response
class UpdateProfileEntity extends Equatable {
  final String message;
  final String status;
  final UpdateProfileDataEntity data; // Contains updated user info

  const UpdateProfileEntity({
    required this.message,
    required this.status,
    required this.data,
  });
  @override
  List<Object?> get props => [message, status, data];
}
