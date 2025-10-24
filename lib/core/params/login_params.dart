import 'package:equatable/equatable.dart';

// Parameters for the LoginUseCase
class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  // Function to convert params to Map for API request data
  Map<String, dynamic> toMap() {
    return {'email': email, 'password': password};
  }

  @override
  List<Object?> get props => [email, password];
}
