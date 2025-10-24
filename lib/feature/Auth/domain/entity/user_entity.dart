import 'package:api_test/feature/Auth/domain/entity/data_entity.dart';
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String message;
  final String status;
  final UserDataEntity data;

  const UserEntity({
    required this.message,
    required this.status,
    required this.data,
  });

  @override
  List<Object?> get props => [message, status, data];
}
