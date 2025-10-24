import 'package:equatable/equatable.dart';

// Represents the "data" object in a successful login
class LoginDataEntity extends Equatable {
  final String token;
  final String username;
  final String email;

  const LoginDataEntity({
    required this.token,
    required this.username,
    required this.email,
  });

  @override
  List<Object?> get props => [token, username, email];
}

// Represents the entire successful login response
class LoginEntity extends Equatable {
  final String message;
  final String status;
  final LoginDataEntity data;

  const LoginEntity({
    required this.message,
    required this.status,
    required this.data,
  });

  @override
  List<Object?> get props => [message, status, data];
}
