import 'package:api_test/core/errors/failure.dart';
import 'package:api_test/core/params/params.dart'; // (الملف الجديد)
import 'package:api_test/feature/Auth/Register/domain/entity/user_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/repoistorey/user_repoistorey.dart';
import 'package:dartz/dartz.dart';

// !! تصليح: تعديل الأخطاء الإملائية
class RegisterUserUseCase {
  final UserRepository userRepository;

  RegisterUserUseCase({required this.userRepository});

  Future<Either<Failure, UserEntity>> call(UserParams userParams) async {
    return await userRepository.registerUser(
      email: userParams.email,
      username: userParams.username,
      password: userParams.password,
      passwordConfirmation: userParams.passwordConfirmation,
      image: userParams.image,
    );
  }
}
