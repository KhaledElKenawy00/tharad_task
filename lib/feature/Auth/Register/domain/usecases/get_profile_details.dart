import 'package:api_test/core/errors/failure.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/profile_details_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/repoistorey/user_repoistorey.dart';
import 'package:dartz/dartz.dart';

// Use case for fetching profile details
class GetProfileDetailsUseCase {
  final UserRepository userRepository;

  GetProfileDetailsUseCase({required this.userRepository});

  // Call method executes the use case
  Future<Either<Failure, ProfileDetailsEntity>> call() async {
    // Delegates the call to the repository
    return await userRepository.getProfileDetails();
  }
}
