import 'package:api_test/core/errors/failure.dart';
import 'package:api_test/feature/Auth/domain/entity/logout_entity.dart';
import 'package:api_test/feature/Auth/domain/repoistorey/user_repoistorey.dart';
import 'package:dartz/dartz.dart';

// Use case for handling the logout process
class LogoutUseCase {
  final UserRepository userRepository;

  LogoutUseCase({required this.userRepository});

  Future<Either<Failure, LogoutEntity>> call() async {
    return await userRepository.logout();
  }
}
