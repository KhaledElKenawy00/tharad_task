import 'package:equatable/equatable.dart';

// Represents the successful logout response structure
class LogoutEntity extends Equatable {
  final String message;
  final dynamic data; // Always null based on your example
  final String status;

  const LogoutEntity({required this.message, this.data, required this.status});

  @override
  List<Object?> get props => [message, data, status];
}
