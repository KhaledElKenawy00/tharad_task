import 'package:api_test/core/errors/failure.dart'; // Ensure path is correct
import 'package:api_test/core/params/update_profile_params.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/update_profile_entity.dart'; // Ensure path is correct
import 'package:api_test/feature/Auth/Register/domain/repoistorey/user_repoistorey.dart';
import 'package:dartz/dartz.dart';

// Use case for updating the user profile
class UpdateProfileUseCase {
  final UserRepository userRepository;

  UpdateProfileUseCase({required this.userRepository});

  // Executes the update operation via the repository
  Future<Either<Failure, UpdateProfileEntity>> call(
    UpdateProfileParams params,
  ) async {
    return await userRepository.updateUser(params);
  }
}
