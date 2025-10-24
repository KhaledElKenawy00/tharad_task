import 'package:api_test/core/databases/cache/cache_helper.dart'; // Ensure path is correct
import 'package:dio/dio.dart';

// Key used to store/retrieve the token in CacheHelper
const String TOKEN_CACHE_KEY = 'user_login_token';

// Dio interceptor to automatically add the Authorization token to requests
class AuthInterceptor extends Interceptor {
  final CacheHelper cacheHelper;

  AuthInterceptor({required this.cacheHelper});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // --- هنا بيبدأ الشغل ---

    // 1. بنتأكد إن الـ request ده مش بتاع login أو register
    if (!options.path.contains('auth/login') &&
        !options.path.contains('auth/register')) {
      // 2. بنقرأ التوكن من الـ CacheHelper
      final String? token = cacheHelper.getDataString(key: TOKEN_CACHE_KEY);

      // 3. لو لقينا التوكن
      if (token != null && token.isNotEmpty) {
        // 4. !! بنضيفه هنا في الـ Header !!
        options.headers['Authorization'] = 'Bearer $token';
        print("--- Interceptor: Token Added ---"); // For debugging
      } else {
        print("--- Interceptor: Token Not Found ---"); // For debugging
        // (ممكن هنا توقف الـ request لو التوكن ضروري ومش موجود)
      }
    }
    // 5. بنكمل الـ request عادي (سواء ضفنا التوكن أو لا)
    super.onRequest(options, handler);
  }
}
