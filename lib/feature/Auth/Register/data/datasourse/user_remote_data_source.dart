import 'package:api_test/core/databases/api/api_consumer.dart';
import 'package:api_test/core/databases/api/end_points.dart';
import 'package:api_test/core/errors/error_model.dart';
import 'package:api_test/core/errors/expentions.dart';
import 'package:api_test/core/params/login_params.dart';
import 'package:api_test/core/params/params.dart';
import 'package:api_test/core/params/update_profile_params.dart';
import 'package:api_test/feature/Auth/Register/data/model/login_model.dart';
import 'package:api_test/feature/Auth/Register/data/model/logout_model.dart';
import 'package:api_test/feature/Auth/Register/data/model/otp_verfication_model.dart';
import 'package:api_test/feature/Auth/Register/data/model/profile_model.dart';
import 'package:api_test/feature/Auth/Register/data/model/update_model.dart';
import 'package:api_test/feature/Auth/Register/data/model/user_model.dart';

abstract class UserRemoteDataSource {
  Future<UserModel> registerNewUser(UserParams userParams);

  Future<OtpVerificationModel> verifyOtp({
    required String email,
    required String otp,
  });
  Future<LoginModel> login(LoginParams params);
  Future<ProfileDetailsModel> getProfileDetails();
  Future<UpdateProfileModel> updateUser(UpdateProfileParams params);
  Future<LogoutModel> logout();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiConsumer apiConsumer;

  UserRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<LogoutModel> logout() async {
    // Interceptor adds token. API uses DELETE method.
    final response = await apiConsumer.delete(EndPoints.logout); // Use DELETE

    if (response != null && response['status'] == 'success') {
      return LogoutModel.fromJson(response);
    } else {
      // Throw error if status is fail or response is null
      throw ServerException(
        response != null
            ? ErrorModel.fromJson(response)
            : ErrorModel(message: 'Logout failed', status: 'fail'),
      );
    }
  }

  @override
  Future<UserModel> registerNewUser(UserParams userParams) async {
    final response = await apiConsumer.post(
      EndPoints.registerUser,
      isFormData: true,
      data: await userParams.toFormData(),
    );

    if (response['status'] == 'success') {
      return UserModel.fromJson(response);
    } else {
      throw ServerException(ErrorModel.fromJson(response));
    }
  }

  @override
  Future<OtpVerificationModel> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.verifyOtp,
      queryParameters: {'email': email, 'otp': otp},
    );

    if (response['status'] == 'success') {
      return OtpVerificationModel.fromJson(response);
    } else {
      throw ServerException(ErrorModel.fromJson(response));
    }
  }

  @override
  Future<LoginModel> login(LoginParams params) async {
    final response = await apiConsumer.post(
      EndPoints.login, // Use the new endpoint
      // Login is usually not FormData unless specified by API
      isFormData: false,
      data: params.toMap(), // Send email and password as map
    );

    // Check status (same logic as others)
    if (response['status'] == 'success') {
      return LoginModel.fromJson(response);
    } else {
      // Throw exception for failure ("Invalid credentials.")
      throw ServerException(ErrorModel.fromJson(response));
    }
  }

  Future<ProfileDetailsModel> getProfileDetails() async {
    // The AuthInterceptor should automatically add the token header
    final response = await apiConsumer.get(EndPoints.profileDetails);

    // Check the status from the full response
    if (response != null &&
        response['status'] == 'success' &&
        response['data'] != null) {
      // Create the model ONLY from the nested 'data' object
      return ProfileDetailsModel.fromJson(response['data']);
    } else {
      // If status is 'fail' or data is missing, throw ServerException
      // Use the existing ErrorModel to parse the error message if available
      throw ServerException(
        response != null
            ? ErrorModel.fromJson(response)
            : ErrorModel(
              message: 'Failed to load profile details',
              status: 'fail',
            ),
      );
    }
  }

  @override
  Future<UpdateProfileModel> updateUser(UpdateProfileParams params) async {
    final response = await apiConsumer.post(
      EndPoints.updateProfile,
      isFormData: true, // Your API uses FormData for update
      data: await params.toFormData(), // Convert params to FormData Map
    );

    if (response != null && response['status'] == 'success') {
      return UpdateProfileModel.fromJson(response); // Parse success response
    } else {
      // Throw error if status is fail or response is null
      throw ServerException(
        response != null
            ? ErrorModel.fromJson(response)
            : ErrorModel(message: 'Profile update failed', status: 'fail'),
      );
    }
  }
}
