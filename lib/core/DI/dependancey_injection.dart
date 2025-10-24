// (افترضت المسارات بناءً على ملفاتك)
import 'package:api_test/core/connection/network_info.dart';
import 'package:api_test/core/databases/api/api_consumer.dart';
import 'package:api_test/core/databases/api/auth_interciptor.dart';
import 'package:api_test/core/databases/api/dio_consumer.dart';
import 'package:api_test/core/databases/cache/cache_helper.dart';
import 'package:api_test/feature/Auth/Register/data/datasourse/user_local_data_source.dart';
import 'package:api_test/feature/Auth/Register/data/datasourse/user_remote_data_source.dart';
import 'package:api_test/feature/Auth/Register/data/repoistorey/user_repoistorey_imp.dart';
import 'package:api_test/feature/Auth/Register/domain/repoistorey/user_repoistorey.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/get_profile_details.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/login_user.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/logout.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/register_new_user.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/update_profile.dart';
import 'package:api_test/feature/Auth/Register/domain/usecases/verifiy_otp.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/login_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/logout_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/otp_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/profile_details_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/register_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/update_profile_cubit.dart';
import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(); // Create the Dio instance

    dio.interceptors.add(AuthInterceptor(cacheHelper: getIt()));

    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

    return dio;
  });
  getIt.registerLazySingleton<CacheHelper>(() => CacheHelper());
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(DataConnectionChecker()),
  );
  getIt.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: getIt()));

  //================
  // Features - Auth
  //================

  // Data sources
  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(apiConsumer: getIt()),
  );
  getIt.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(cacheHelper: getIt()),
  );

  // Repositories (بنستخدم الأسماء اللي صلحناها)
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      networkInfo: getIt(),
      userRemoteDataSource: getIt(),
      userLocalDataSource: getIt(),
    ),
  );

  getIt.registerLazySingleton<RegisterUserUseCase>(
    () => RegisterUserUseCase(userRepository: getIt()),
  );

  getIt.registerFactory<RegisterCubit>(
    () => RegisterCubit(registerUserUseCase: getIt()),
  );
  getIt.registerLazySingleton<VerifyOtpUseCase>(
    () => VerifyOtpUseCase(userRepository: getIt()),
  );
  getIt.registerFactory<OtpCubit>(() => OtpCubit(verifyOtpUseCase: getIt()));

  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(userRepository: getIt()),
  );

  getIt.registerFactory<LoginCubit>(() => LoginCubit(loginUseCase: getIt()));
  getIt.registerLazySingleton<GetProfileDetailsUseCase>(
    () => GetProfileDetailsUseCase(userRepository: getIt()),
  );

  getIt.registerFactory<ProfileDetailsCubit>(
    () => ProfileDetailsCubit(getProfileDetailsUseCase: getIt()),
  );

  getIt.registerLazySingleton<UpdateProfileUseCase>(
    () => UpdateProfileUseCase(userRepository: getIt()),
  );

  getIt.registerFactory<UpdateProfileCubit>(
    () => UpdateProfileCubit(updateProfileUseCase: getIt()),
  );

  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(userRepository: getIt()),
  );

  getIt.registerFactory<LogoutCubit>(() => LogoutCubit(logoutUseCase: getIt()));
}
