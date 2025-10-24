import 'package:equatable/equatable.dart';

// Represents the user profile data ("data" object in the response)
class ProfileDetailsEntity extends Equatable {
  final int id;
  final String username;
  final String email;
  final String image; // URL

  const ProfileDetailsEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.image,
  });

  @override
  List<Object?> get props => [id, username, email, image];
}
