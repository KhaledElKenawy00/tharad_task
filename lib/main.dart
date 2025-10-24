import 'package:api_test/core/DI/dependancey_injection.dart' as di;
import 'package:api_test/core/databases/cache/cache_helper.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/register_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/screens/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await CacheHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Wrap everything with ScreenUtilInit
    return ScreenUtilInit(
      // Set your design size (e.g., Figma design dimensions)
      designSize: const Size(375, 812), // Example: iPhone X size
      minTextAdapt: true, // Adapts text size based on screen
      splitScreenMode: true, // Supports split screen on tablets/foldables
      builder: (context, child) {
        // 3. Your BlocProvider and MaterialApp go inside the builder
        return BlocProvider(
          create: (context) => di.getIt<RegisterCubit>(),
          child: MaterialApp(
            title: 'Clean Arch App',
            theme: ThemeData(
              // Optional: Set up your app theme
              primarySwatch: Colors.blue,
              visualDensity: VisualDensity.adaptivePlatformDensity,
            ),
            home: child, // Use the child passed by the builder
            debugShowCheckedModeBanner: false,
          ),
        );
      },
      // 4. Pass your initial screen as the child
      child: const RegisterScreen(),
    );
  }
}
