import 'package:api_test/feature/Auth/Register/domain/entity/login_entity.dart';

// Model for the "data" object
class LoginDataModel extends LoginDataEntity {
  const LoginDataModel({
    required super.token,
    required super.username,
    required super.email,
  });

  factory LoginDataModel.fromJson(Map<String, dynamic> json) {
    return LoginDataModel(
      token: json['token'],
      username: json['username'],
      email: json['email'],
    );
  }

  // Optional: toJson if you want to cache this specific data
  Map<String, dynamic> toJson() {
    return {'token': token, 'username': username, 'email': email};
  }
}

// Model for the entire response
class LoginModel extends LoginEntity {
  const LoginModel({
    required super.message,
    required super.status,
    required super.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      message: json['message'],
      status: json['status'],
      data: LoginDataModel.fromJson(json['data']),
    );
  }
}
