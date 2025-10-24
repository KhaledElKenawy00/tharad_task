import 'dart:io';
import 'package:api_test/core/const/color.dart';
import 'package:api_test/core/const/fonts.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/register_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/register_state.dart';
import 'package:api_test/feature/Auth/Register/presentation/screens/login_screen.dart';
import 'package:api_test/feature/Auth/Register/presentation/screens/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dotted_border/dotted_border.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  File? _image;

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 80);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("اختر من المعرض"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("التقط صورة بالكاميرا"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    if (_image == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('من فضلك اختر صورة.')));
      return;
    }

    context.read<RegisterCubit>().register(
      email: _emailController.text,
      username: _usernameController.text,
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
      image: _image!,
    );
  }

  InputDecoration _inputDecoration({Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFF0E6DE),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFFF0E6DE), width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.userEntity.message),
                backgroundColor: Colors.green,
              ),
            );

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder:
                    (context) => OtpScreen(email: state.userEntity.data.email),
              ),
            );
          } else if (state is RegisterFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is RegisterLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 25.sp,
                  vertical: 50.h,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/logo.png", height: 70.h),
                    SizedBox(height: 8.h),
                    Text(
                      "إنشاء حساب جديد",
                      style: TextStyle(
                        fontFamily: fTajawal,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.h),

                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "الصورة الشخصية",
                        style: TextStyle(fontFamily: fTajawal, fontSize: 12.sp),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    GestureDetector(
                      onTap: _showImageSourceDialog,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          DottedBorder(
                            child: Container(
                              width: double.infinity,
                              height: 100,
                              alignment: Alignment.center,
                              child:
                                  _image == null
                                      ? Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/camera.png",
                                            height: 30.h,
                                            width: 30.w,
                                          ),
                                          SizedBox(height: 8.h),
                                          Text(
                                            "الملفات المسموح بها: JPEG , PNG",
                                            style: TextStyle(
                                              fontFamily: fTajawal,
                                              fontSize: 10.sp,
                                            ),
                                          ),
                                          Text(
                                            "الحد الأقصى: 5MB",
                                            style: TextStyle(
                                              fontFamily: fTajawal,
                                              fontSize: 10.sp,
                                            ),
                                          ),
                                        ],
                                      )
                                      : ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.file(
                                          _image!,
                                          width: double.infinity,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                            ),
                          ),
                          if (_image != null)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () => setState(() => _image = null),
                                child: const CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.black54,
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // Username
                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "اسم المستخدم",
                        style: TextStyle(fontFamily: fTajawal, fontSize: 12.sp),
                      ),
                    ),
                    TextFormField(
                      controller: _usernameController,
                      decoration: _inputDecoration(),
                      validator:
                          (v) => v!.isEmpty ? 'اسم المستخدم مطلوب' : null,
                      style: TextStyle(fontFamily: fTajawal),
                    ),
                    SizedBox(height: 10.h),

                    // Email
                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "البريد الإلكتروني",
                        style: TextStyle(fontFamily: fTajawal, fontSize: 12.sp),
                      ),
                    ),
                    TextFormField(
                      controller: _emailController,
                      decoration: _inputDecoration(),
                      keyboardType: TextInputType.emailAddress,
                      validator:
                          (v) => v!.isEmpty ? 'البريد الإلكتروني مطلوب' : null,
                      style: TextStyle(fontFamily: fTajawal),
                    ),
                    SizedBox(height: 10.h),

                    // Password
                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "كلمة المرور",
                        style: TextStyle(fontFamily: fTajawal, fontSize: 12.sp),
                      ),
                    ),
                    TextFormField(
                      controller: _passwordController,
                      decoration: _inputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed:
                              () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                        ),
                      ),
                      obscureText: _obscurePassword,
                      validator:
                          (v) => v!.isEmpty ? 'كلمة المرور مطلوبة' : null,
                      style: TextStyle(fontFamily: fTajawal),
                    ),
                    SizedBox(height: 10.h),

                    // Confirm Password
                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "تأكيد كلمة المرور",
                        style: TextStyle(fontFamily: fTajawal, fontSize: 12.sp),
                      ),
                    ),
                    TextFormField(
                      controller: _confirmPasswordController,
                      decoration: _inputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed:
                              () => setState(
                                () =>
                                    _obscureConfirmPassword =
                                        !_obscureConfirmPassword,
                              ),
                        ),
                      ),
                      obscureText: _obscureConfirmPassword,
                      validator: (v) {
                        if (v!.isEmpty) return 'يرجى تأكيد كلمة المرور';
                        if (v != _passwordController.text) {
                          return 'كلمتا المرور غير متطابقتين';
                        }
                        return null;
                      },
                      style: TextStyle(fontFamily: fTajawal),
                    ),
                    SizedBox(height: 15.h),
                    Container(
                      width: double.infinity,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF5CC7A3), Color(0xFF265355)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ElevatedButton(
                        onPressed:
                            (state is RegisterLoading) ? null : _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.transparent, // اجعل الخلفية شفافة
                          shadowColor: Colors.transparent, // أزل الظل
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'انشاء حساب جديد',
                          style: TextStyle(
                            fontFamily: fTajawal,
                            fontSize: 16.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                          child: Text(
                            "تسجيل الدخول",
                            style: TextStyle(
                              fontFamily: fTajawal,
                              fontSize: 14.sp,
                              color: primaryColor,
                              decoration: TextDecoration.underline,
                              decorationColor: primaryColor,
                            ),
                          ),
                        ),
                        Text(
                          "لديك حساب؟ ",
                          style: TextStyle(
                            fontFamily: fTajawal,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
