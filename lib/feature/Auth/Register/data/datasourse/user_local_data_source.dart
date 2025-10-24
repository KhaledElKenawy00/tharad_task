import 'dart:convert';
import 'package:api_test/core/databases/api/auth_interciptor.dart';
import 'package:api_test/core/databases/cache/cache_helper.dart';
import 'package:api_test/core/errors/expentions.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/data/model/user_model.dart'; // Ensure correct path

// Key for storing the registered/updated user profile data (UserModel includes message, status, data)
const String CACHED_USER_KEY = 'CACHED_USER';
// Key for storing ONLY the login token (String), used by AuthInterceptor
// Note: It used 'user_login_token' in AuthInterceptor, ensure consistency
// const String TOKEN_CACHE_KEY = 'TOKEN_CACHE'; // Using the one from AuthInterceptor below

abstract class UserLocalDataSource {
  /// Caches the full user model (typically after register or profile update).
  Future<void> cacheUser(UserModel userToCache);

  /// Retrieves the cached full user model.
  Future<UserModel> getLastUser();

  /// Caches the authentication token (received after login).
  Future<void> cacheToken(String token);

  /// Retrieves the cached authentication token.
  Future<String?> getToken();

  /// Removes the cached authentication token (e.g., on logout).
  Future<void> clearToken();
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final CacheHelper cacheHelper;

  UserLocalDataSourceImpl({required this.cacheHelper});

  @override
  Future<void> cacheUser(UserModel userToCache) async {
    // Convert UserModel to JSON string before saving
    await cacheHelper.saveData(
      key: CACHED_USER_KEY,
      value: json.encode(userToCache.toJson()),
    );
    print("--- Local DS: User Cached ---");
  }

  @override
  Future<UserModel> getLastUser() async {
    // Made async to match Future return type
    final jsonString = cacheHelper.getDataString(key: CACHED_USER_KEY);
    if (jsonString != null) {
      try {
        // Decode JSON string to Map, then Map to UserModel
        return UserModel.fromJson(json.decode(jsonString));
      } catch (e) {
        print("--- Local DS Error: Failed to decode user - $e ---");
        // Throw if decoding fails
        throw CacheExeption(errorMessage: "Failed to decode cached user data.");
      }
    } else {
      // Throw if no user data is found in cache
      throw CacheExeption(errorMessage: "No cached user found.");
    }
  }

  // --- Token Methods Implementation ---

  @override
  Future<void> cacheToken(String token) async {
    // Use the key defined in AuthInterceptor for consistency
    await cacheHelper.saveData(key: TOKEN_CACHE_KEY, value: token);
    print("--- Local DS: Token Cached ---");
  }

  @override
  Future<String?> getToken() async {
    // Retrieve the token as a string
    return cacheHelper.getDataString(key: TOKEN_CACHE_KEY);
  }

  @override
  Future<void> clearToken() async {
    // Remove the token from cache
    await cacheHelper.removeData(key: TOKEN_CACHE_KEY);
    print("--- Local DS: Token Cleared ---");
  }
}
