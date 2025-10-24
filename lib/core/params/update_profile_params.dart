import 'dart:io';
import 'package:dio/dio.dart'; // Needed for MultipartFile
import 'package:equatable/equatable.dart';

// Data class holding all parameters for the profile update request
class UpdateProfileParams extends Equatable {
  final String username;
  final String email;
  final String currentPassword;
  final String? newPassword; // Optional
  final String? newPasswordConfirmation; // Optional
  final File? image; // Optional (the File object if user picked a new one)

  const UpdateProfileParams({
    required this.username,
    required this.email,
    required this.currentPassword,
    this.newPassword,
    this.newPasswordConfirmation,
    this.image,
  });

  // Converts parameters to a FormData Map for the API request
  Future<Map<String, dynamic>> toFormData() async {
    final Map<String, dynamic> data = {
      'username': username,
      'email': email,
      'password':
          currentPassword, // API expects 'password' for current password
      '_method': 'PUT', // Required by your API for updates via POST
    };

    // Only include new password fields if a new password is provided
    if (newPassword != null && newPassword!.isNotEmpty) {
      data['new_password'] = newPassword;
      // Ensure confirmation matches new password (validation should happen in UI)
      if (newPasswordConfirmation == newPassword) {
        data['new_password_confirmation'] = newPasswordConfirmation;
      }
    }

    // Only include the image file if a new one was selected
    if (image != null) {
      String fileName = image!.path.split('/').last;
      // API expects the file under the 'files' key as a list
      data['files'] = [
        await MultipartFile.fromFile(image!.path, filename: fileName),
      ];
    }

    return data;
  }

  @override
  List<Object?> get props => [
    username,
    email,
    currentPassword,
    newPassword,
    newPasswordConfirmation,
    image,
  ];
}
