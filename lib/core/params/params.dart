// !! إضافة: الملف ده كان ناقص عندك.
// الـ UseCase والـ DataSource بيعتمدوا عليه
import 'dart:io';
import 'package:api_test/core/databases/api/end_points.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

class UserParams extends Equatable {
  final String email;
  final String username;
  final String password;
  final String passwordConfirmation;
  final File image;

  const UserParams({
    required this.email,
    required this.username,
    required this.password,
    required this.passwordConfirmation,
    required this.image,
  });

  // الدالة دي اللي هتحول الداتا لـ FormData عشان تتبعت
  Future<Map<String, dynamic>> toFormData() async {
    String fileName = image.path.split('/').last;
    return {
      'image': await MultipartFile.fromFile(image.path, filename: fileName),
      ApiKey.email: email,
      ApiKey.username: username,
      ApiKey.password: password,
      ApiKey.passwordConfirmation: passwordConfirmation,
    };
  }

  @override
  List<Object?> get props => [email, username, password, image];
}
