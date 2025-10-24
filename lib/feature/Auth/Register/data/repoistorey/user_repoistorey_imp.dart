import 'dart:io';
import 'package:api_test/core/connection/network_info.dart';
import 'package:api_test/core/errors/expentions.dart'; // Ensure correct path
import 'package:api_test/core/errors/failure.dart';
import 'package:api_test/core/params/login_params.dart';
import 'package:api_test/core/params/params.dart'; // Ensure correct path (UserParams)
import 'package:api_test/core/params/update_profile_params.dart';
import 'package:api_test/feature/Auth/Register/data/datasourse/user_local_data_source.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/data/datasourse/user_remote_data_source.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/data/model/data_model.dart';
import 'package:api_test/feature/Auth/Register/data/model/user_model.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/login_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/logout_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/otp_verfication_entity.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/domain/entity/profile_details_entity.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/domain/entity/update_profile_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/user_entity.dart';
import 'package:api_test/feature/Auth/Register/domain/repoistorey/user_repoistorey.dart'; // Ensure correct path and name
import 'package:dartz/dartz.dart';

// Assuming UserRepository is the correct interface name
class UserRepositoryImpl implements UserRepository {
  final NetworkInfo networkInfo;
  final UserRemoteDataSource userRemoteDataSource;
  final UserLocalDataSource userLocalDataSource;

  UserRepositoryImpl({
    required this.networkInfo,
    required this.userRemoteDataSource,
    required this.userLocalDataSource,
  });

  @override
  Future<Either<Failure, UserEntity>> registerUser({
    required String email,
    required String username,
    required String password,
    required String passwordConfirmation,
    required File image,
  }) async {
    // Check network safely
    if (await networkInfo.isConnected == true) {
      try {
        UserParams userParams = UserParams(
          email: email,
          username: username,
          password: password,
          passwordConfirmation: passwordConfirmation,
          image: image,
        );
        final user = await userRemoteDataSource.registerNewUser(userParams);
        // Cache user details after registration
        await userLocalDataSource.cacheUser(user);
        return Right(user);
      } on ServerException catch (e) {
        return Left(Failure(errMessage: e.errorModel.message));
      } catch (e) {
        // Generic catch
        return Left(
          Failure(errMessage: 'Registration failed: ${e.toString()}'),
        );
      }
    } else {
      return Left(
        Failure(errMessage: "No internet connection for registration."),
      );
    }
  }

  @override
  Future<Either<Failure, LogoutEntity>> logout() async {
    // Check network first
    if (await networkInfo.isConnected == true) {
      try {
        // Call the remote logout endpoint
        final logoutResult = await userRemoteDataSource.logout();

        // !! Clear the token from local storage AFTER successful API call !!
        await userLocalDataSource.clearToken();
        print("✅ Token cleared successfully after logout."); // Debugging

        return Right(logoutResult); // Return success
      } on ServerException catch (e) {
        // Handle API errors during logout
        print("❌ Logout API Error: ${e.errorModel.message}"); // Debugging
        // Even if API fails, try to clear local token as a fallback? (Optional)
        // await userLocalDataSource.clearToken();
        return Left(Failure(errMessage: e.errorModel.message));
      } catch (e) {
        // Handle other errors (e.g., clearing token failure)
        print("❌ Logout Unexpected Error: ${e.toString()}"); // Debugging
        // Definitely try to clear token if any error occurs
        await userLocalDataSource.clearToken();
        return Left(Failure(errMessage: 'Logout failed: ${e.toString()}'));
      }
    } else {
      // No internet, but we should still clear the local token
      await userLocalDataSource.clearToken();
      print(
        "⚠️ No internet, but token cleared locally during logout attempt.",
      ); // Debugging
      // Return a specific failure or maybe success since the token is cleared locally?
      // Let's return failure indicating API wasn't reached.
      return Left(
        Failure(errMessage: "No internet connection. Logged out locally."),
      );
    }
  }

  @override
  Future<Either<Failure, OtpVerificationEntity>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    // Check network safely
    if (await networkInfo.isConnected == true) {
      try {
        final result = await userRemoteDataSource.verifyOtp(
          email: email,
          otp: otp,
        );
        return Right(result);
      } on ServerException catch (e) {
        return Left(Failure(errMessage: e.errorModel.message));
      } catch (e) {
        // Generic catch
        return Left(
          Failure(errMessage: 'OTP verification failed: ${e.toString()}'),
        );
      }
    } else {
      return Left(Failure(errMessage: "No internet connection."));
    }
  }

  Future<Either<Failure, LoginEntity>> login(LoginParams params) async {
    // Check network connection
    if (await networkInfo.isConnected == true) {
      try {
        // 1. Call the API to log in
        final loginResult = await userRemoteDataSource.login(params);

        // 2. !! CACHE THE TOKEN HERE !!
        //    After the API call is successful, before returning Right().
        //    Make sure loginResult.data.token correctly accesses the token string.
        await userLocalDataSource.cacheToken(loginResult.data.token);
        print(
          "✅ Token cached successfully in repository.${loginResult.data.token}",
        ); // For debugging

        // 3. Return the successful login result
        return Right(loginResult);
      } on ServerException catch (e) {
        // Handle API errors (like invalid credentials)
        print("❌ Login API Error: ${e.errorModel.message}"); // For debugging
        return Left(Failure(errMessage: e.errorModel.message));
      } catch (e) {
        // Handle other errors (like caching failure, unexpected issues)
        print("❌ Login Unexpected Error: ${e.toString()}"); // For debugging
        return Left(
          Failure(errMessage: 'Login failed unexpectedly: ${e.toString()}'),
        );
      }
    } else {
      // Handle no internet connection
      return Left(Failure(errMessage: "No internet connection."));
    }
  }

  // Add getProfileDetails implementation if needed
  @override
  Future<Either<Failure, ProfileDetailsEntity>> getProfileDetails() async {
    if (await networkInfo.isConnected == true) {
      try {
        final profileData = await userRemoteDataSource.getProfileDetails();
        return Right(profileData);
      } on ServerException catch (e) {
        return Left(Failure(errMessage: e.errorModel.message));
      } catch (e) {
        return Left(
          Failure(errMessage: 'Failed to get profile details: ${e.toString()}'),
        );
      }
    } else {
      // Optionally try loading from cache here if implemented
      return Left(Failure(errMessage: "No internet connection."));
    }
  }

  @override
  Future<Either<Failure, UpdateProfileEntity>> updateUser(
    UpdateProfileParams params,
  ) async {
    if (await networkInfo.isConnected == true) {
      // Safe network check
      try {
        final remoteResult = await userRemoteDataSource.updateUser(
          params,
        ); // Call remote source

        // --- Update Cache Logic ---
        try {
          final oldCachedUser = await userLocalDataSource.getLastUser();
          final UserDataModel updatedData = UserDataModel(
            // Assuming UserDataModel exists
            email: remoteResult.data.email,
            image: remoteResult.data.image,
            username: remoteResult.data.username,
            otp: oldCachedUser.data.otp, // Preserve OTP
          );
          final userToCache = UserModel(
            // Assuming UserModel exists
            message: remoteResult.message,
            status: remoteResult.status,
            data: updatedData,
          );
          await userLocalDataSource.cacheUser(
            userToCache,
          ); // Cache the combined data
        } catch (e) {
          print(
            "Failed to update cache after profile update: $e",
          ); // Log cache errors
        }
        // --- End Update Cache Logic ---

        return Right(remoteResult); // Return success from API
      } on ServerException catch (e) {
        return Left(
          Failure(errMessage: e.errorModel.message),
        ); // Return API failure
      } catch (e) {
        return Left(
          Failure(errMessage: 'Profile update failed: ${e.toString()}'),
        ); // Return unexpected failure
      }
    } else {
      return Left(
        Failure(errMessage: "No internet connection to update profile."),
      ); // Return network failure
    }
  }
}
