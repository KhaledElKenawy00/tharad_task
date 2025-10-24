import 'dart:async';
import 'package:api_test/core/DI/dependancey_injection.dart';
import 'package:api_test/core/const/color.dart';
import 'package:api_test/core/const/fonts.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/otp_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/otp_state.dart';
import 'package:api_test/feature/Auth/Register/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatelessWidget {
  final String email;
  const OtpScreen({Key? key, required this.email}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OtpCubit>(),
      child: _OtpScreenView(email: email),
    );
  }
}

class _OtpScreenView extends StatefulWidget {
  final String email;
  const _OtpScreenView({required this.email});

  @override
  State<_OtpScreenView> createState() => _OtpScreenViewState();
}

class _OtpScreenViewState extends State<_OtpScreenView> {
  Timer? _timer;
  int _start = 60;
  bool _isResendEnabled = false;
  final _pinController = TextEditingController();

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    setState(() {
      _isResendEnabled = false;
      _start = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          _isResendEnabled = true;
          timer.cancel();
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pinController.dispose();
    super.dispose();
  }

  void _onResendOtp() {
    if (_isResendEnabled) {
      print("اعادة ارسال رمز التحقق ........");
      startTimer();
    }
  }

  void _onVerifyOtp() {
    final String pin = _pinController.text;

    if (pin.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "من فضلك أدخل رمز التحقق المكون من 4 أرقام",
            style: TextStyle(
              fontFamily: fTajawal,
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: primaryColor,
        ),
      );
      return;
    }

    context.read<OtpCubit>().verifyOtp(email: widget.email, otp: pin);
  }

  @override
  Widget build(BuildContext context) {
    const primaryGradient = LinearGradient(
      colors: [Color(0xFF5CC7A3), Color(0xFF265355)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<OtpCubit, OtpState>(
        listener: (context, state) {
          if (state is OtpSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.verificationEntity.message,
                  style: TextStyle(
                    fontFamily: fTajawal,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: primaryColor,
              ),
            );
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          } else if (state is OtpFailure) {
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
                backgroundColor: primaryColor,
              ),
            );
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// --- Logo ---
                  Image.asset(
                    'assets/logo.png', // ضع اللوجو هنا
                    width: 178.w,
                    height: 58.h,
                  ),
                  SizedBox(height: 24.h),

                  /// --- Title ---
                  Text(
                    'رمز التحقق',
                    style: TextStyle(
                      fontFamily: fTajawal,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5.h),

                  /// --- Subtitle ---
                  Text(
                    'لاستكمال فتح حسابك ادخل رمز التحقق المرسل عبر البريد الإلكتروني',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: fTajawal,
                      fontSize: 16.sp,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 40.h),

                  /// --- Pinput ---
                  Pinput(
                    controller: _pinController,
                    length: 4,
                    defaultPinTheme: PinTheme(
                      width: 60.w,
                      height: 60.h,
                      textStyle: TextStyle(
                        fontSize: 22.sp,
                        fontFamily: fTajawal,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0E6DE),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.transparent),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),

                  /// --- Timer and Resend ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // --- Left side: resend section ---
                      Row(
                        children: [
                          TextButton(
                            onPressed: _isResendEnabled ? _onResendOtp : null,
                            style: TextButton.styleFrom(
                              padding:
                                  EdgeInsets.zero, // يخلي الزرار صغير ومنسق
                              minimumSize: Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'إعادة الإرسال',

                              style: TextStyle(
                                fontFamily: fTajawal,
                                fontSize: 14.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: primaryColor,
                                color:
                                    _isResendEnabled
                                        ? primaryColor
                                        : Colors.grey,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            '  لم يصلك رمز؟ ',
                            style: TextStyle(
                              fontFamily: fTajawal,
                              fontSize: 14.sp,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      // --- Right side: timer ---
                      Text(
                        _start > 0
                            ? '00:${_start.toString().padLeft(2, '0')} sec'
                            : '00:00 sec',
                        style: TextStyle(
                          fontFamily: fTajawal,
                          fontSize: 14.sp,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 40.h),

                  /// --- Gradient Button ---
                  Container(
                    width: double.infinity,
                    height: 48.h,
                    decoration: BoxDecoration(
                      gradient: primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: BlocBuilder<OtpCubit, OtpState>(
                      builder: (context, state) {
                        final isLoading = state is OtpLoading;
                        return ElevatedButton(
                          onPressed: isLoading ? null : _onVerifyOtp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child:
                              isLoading
                                  ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                  : Text(
                                    'متابعة',
                                    style: TextStyle(
                                      fontFamily: 'fTajawal',
                                      fontSize: 16.sp,
                                      color: Colors.white,
                                    ),
                                  ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
