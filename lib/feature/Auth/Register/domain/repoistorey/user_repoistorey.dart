import 'dart:io';
import 'package:api_test/core/errors/failure.dart';
import 'package:api_test/core/params/login_params.dart';
import 'package:api_test/core/params/update_profile_params.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/login_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/logout_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/otp_verfication_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/profile_details_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/update_profile_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepository {
  Future<Either<Failure, UserEntity>> registerUser({
    required String email,
    required String username,
    required String password,
    required String passwordConfirmation,
    required File image,
  });
  Future<Either<Failure, OtpVerificationEntity>> verifyOtp({
    required String email,
    required String otp,
  });
  Future<Either<Failure, LoginEntity>> login(LoginParams params);
  Future<Either<Failure, ProfileDetailsEntity>> getProfileDetails();
  Future<Either<Failure, UpdateProfileEntity>> updateUser(
    UpdateProfileParams params,
  );
  Future<Either<Failure, LogoutEntity>> logout();
}
