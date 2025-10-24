import 'package:api_test/core/errors/failure.dart';
import 'package:api_test/core/params/login_params.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/login_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/repoistorey/user_repoistorey.dart'; // Ensure correct path
import 'package:dartz/dartz.dart';

class LoginUseCase {
  final UserRepository userRepository;

  LoginUseCase({required this.userRepository});

  Future<Either<Failure, LoginEntity>> call(LoginParams params) async {
    return await userRepository.login(params);
  }
}
