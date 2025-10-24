import 'package:api_test/core/DI/dependancey_injection.dart';
import 'package:api_test/core/const/color.dart';
import 'package:api_test/core/const/fonts.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/login_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/login_state.dart';
import 'package:api_test/feature/Auth/Register/presentation/screens/profile_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatelessWidget {
  final String? email;
  const LoginPage({Key? key, this.email}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: LoginPageView(email: email),
    );
  }
}

class LoginPageView extends StatefulWidget {
  final String? email;
  const LoginPageView({Key? key, this.email}) : super(key: key);

  @override
  State<LoginPageView> createState() => _LoginPageViewState();
}

class _LoginPageViewState extends State<LoginPageView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    if (widget.email != null) {
      _emailController.text = widget.email!;
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    context.read<LoginCubit>().login(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  void _navigateToRegister() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _forgotPassword() {
    print("Forgot Password tapped");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.loginEntity.message,
                  style: TextStyle(
                    fontFamily: fTajawal,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: primaryColor,
              ),
            );
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const ProfileDetailsScreen(),
              ),
            );
          } else if (state is LoginFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage,
                  style: TextStyle(
                    fontFamily: fTajawal,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 120.h),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Logo
                Image.asset("assets/logo.png", height: 100.h),
                SizedBox(height: 40.h),

                Text(
                  "تسجيل الدخول",
                  style: TextStyle(
                    fontFamily: fTajawal,
                    fontSize: 25.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 30.h),

                // Email Field
                Align(
                  alignment: Alignment.topRight,
                  child: Text(
                    "البريد الإلكتروني",
                    style: TextStyle(fontFamily: fTajawal, fontSize: 12.sp),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0E6DE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextFormField(
                    controller: _emailController,
                    style: TextStyle(fontFamily: fTajawal, fontSize: 14.sp),
                    decoration: InputDecoration(
                      hintText: 'البريد الإلكتروني',
                      hintStyle: TextStyle(
                        fontFamily: fTajawal,
                        color: Colors.grey.shade600,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                    ),
                    validator:
                        (v) => v!.isEmpty ? 'البريد الإلكتروني مطلوب' : null,
                  ),
                ),
                SizedBox(height: 15.h),

                // Password Field
                Align(
                  alignment: Alignment.topRight,
                  child: Text(
                    "كلمة المرور",
                    style: TextStyle(fontFamily: fTajawal, fontSize: 12.sp),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0E6DE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    style: TextStyle(fontFamily: fTajawal, fontSize: 14.sp),
                    decoration: InputDecoration(
                      hintText: 'كلمة المرور',
                      hintStyle: TextStyle(
                        fontFamily: fTajawal,
                        color: Colors.grey.shade600,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey.shade700,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    validator: (v) => v!.isEmpty ? 'كلمة المرور مطلوبة' : null,
                  ),
                ),
                SizedBox(height: 10.h),

                // Remember Me + Forgot Password
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // --- Left side: Forgot Password ---
                    TextButton(
                      onPressed: _forgotPassword,
                      child: Text(
                        "هل نسيت كلمة المرور؟",
                        style: TextStyle(
                          fontFamily: fTajawal,
                          fontSize: 14.sp,
                          color: primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    // --- Right side: Remember Me ---
                    Row(
                      children: [
                        Text(
                          "تذكرني",
                          style: TextStyle(
                            fontFamily: fTajawal,
                            fontSize: 14.sp,
                            color: Colors.black87,
                          ),
                        ),
                        Checkbox(
                          value: _rememberMe,
                          activeColor: primaryColor,
                          onChanged: (value) {
                            setState(() {
                              _rememberMe = value ?? false;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 25.h),

                // Login Button
                BlocBuilder<LoginCubit, LoginState>(
                  builder: (context, state) {
                    final isLoading = state is LoginLoading;
                    return GestureDetector(
                      onTap: isLoading ? null : _login,
                      child: Container(
                        width: double.infinity,
                        height: 48.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF5CC7A3), Color(0xFF265355)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                        alignment: Alignment.center,
                        child:
                            isLoading
                                ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                                : Text(
                                  "تسجيل الدخول",
                                  style: TextStyle(
                                    fontFamily: fTajawal,
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h),

                // Create Account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "ليس لديك حساب؟ ",
                      style: TextStyle(
                        fontFamily: fTajawal,
                        fontSize: 14.sp,
                        color: Colors.black87,
                      ),
                    ),
                    TextButton(
                      onPressed: _navigateToRegister,
                      child: Text(
                        "إنشاء حساب جديد",
                        style: TextStyle(
                          fontFamily: fTajawal,
                          fontSize: 14.sp,
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
