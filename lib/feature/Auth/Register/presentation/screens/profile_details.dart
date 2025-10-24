import 'dart:io';
import 'package:api_test/core/DI/dependancey_injection.dart'; // Ensure correct path
import 'package:api_test/core/params/update_profile_params.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/logout_cubit.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/logout_state.dart';
import 'package:api_test/feature/Auth/Register/presentation/cubit/profile_details_cubit.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/presentation/cubit/profile_details_state.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/presentation/cubit/update_profile_cubit.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/presentation/cubit/update_profile_state.dart'; // Ensure correct path
import 'package:api_test/feature/Auth/Register/presentation/screens/register_screen.dart'; // Ensure correct path
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

// Provides the necessary Cubits for this screen
class ProfileDetailsScreen extends StatelessWidget {
  const ProfileDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Cubit to load profile details initially
        BlocProvider(
          create:
              (context) => getIt<ProfileDetailsCubit>()..fetchProfileDetails(),
        ),
        // Cubit to handle profile updates (saving changes)
        BlocProvider(create: (context) => getIt<UpdateProfileCubit>()),
        // Cubit to handle logout
        BlocProvider(create: (context) => getIt<LogoutCubit>()),
      ],
      child: const ProfileDetailsView(), // The main UI widget
    );
  }
}

// StatefulWidget to manage the form state and local UI changes (like selected image)
class ProfileDetailsView extends StatefulWidget {
  const ProfileDetailsView({Key? key}) : super(key: key);

  @override
  State<ProfileDetailsView> createState() => _ProfileDetailsViewState();
}

class _ProfileDetailsViewState extends State<ProfileDetailsView> {
  final _formKey = GlobalKey<FormState>(); // Key for form validation
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _currentPasswordController =
      TextEditingController(); // Renamed for clarity
  final _newPasswordController = TextEditingController();
  final _confirmNewPasswordController = TextEditingController(); // Renamed

  File? _imageFile; // Holds the newly selected image file
  String? _initialImageUrl; // Stores the image URL loaded from the API
  final picker = ImagePicker(); // Instance of image picker

  // --- Style constants (copied from your previous code) ---
  final String fTajawal = 'Tajawal';
  final Color primaryColor = const Color(0xFF265355);
  final Color secondaryColor = const Color(0xFF5CC7A3);

  @override
  void dispose() {
    // Dispose controllers to free up resources
    _usernameController.dispose();
    _emailController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmNewPasswordController.dispose();
    super.dispose();
  }

  /// Picks an image from the specified source (gallery or camera).
  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(
            pickedFile.path,
          ); // Update state with the selected image file
        });
      }
    } catch (e) {
      print("Error picking image: $e");
      // Optionally show a snackbar to the user
      if (mounted) {
        // Check if the widget is still in the tree
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'خطأ في التقاط الصورة : $e',
              style: TextStyle(fontFamily: fTajawal, fontSize: 20.sp),
            ),
            backgroundColor: primaryColor,
          ),
        );
      }
    }
  }

  /// Shows a bottom sheet to choose between gallery and camera.
  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder:
          (_) => SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: Text(
                    'اختر من المعرض',
                    style: TextStyle(fontFamily: fTajawal, fontSize: 18.sp),
                  ), // Choose from Gallery
                  onTap: () async {
                    Navigator.pop(context); // Close bottom sheet
                    await _pickImage(ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: Text(
                    'التقط صورة بالكاميرا',
                    style: TextStyle(fontFamily: fTajawal, fontSize: 18.sp),
                  ), // Take photo with Camera
                  onTap: () async {
                    Navigator.pop(context); // Close bottom sheet
                    await _pickImage(ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
    );
  }

  /// Validates the form and calls the UpdateProfileCubit.
  void _submitUpdate() {
    // Validate all form fields based on their validator functions
    if (!_formKey.currentState!.validate()) {
      print("Form validation failed");
      return; // Don't proceed if validation fails
    }
    print("Form validation passed");

    // Create the parameters object with data from controllers and the image file
    final params = UpdateProfileParams(
      username: _usernameController.text,
      email: _emailController.text,
      currentPassword: _currentPasswordController.text,
      // Send null if new password fields are empty, otherwise send the text
      newPassword:
          _newPasswordController.text.isNotEmpty
              ? _newPasswordController.text
              : null,
      newPasswordConfirmation:
          _confirmNewPasswordController.text.isNotEmpty
              ? _confirmNewPasswordController.text
              : null,
      image:
          _imageFile, // Send the File object (can be null if no new image was picked)
    );

    print("Submitting update request...");
    // Call the cubit method responsible for the API call
    context.read<UpdateProfileCubit>().updateUserProfile(params);
  }

  /// Shows a confirmation dialog and calls the LogoutCubit if confirmed.
  void _confirmAndLogout() {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            'تأكيد تسجيل الخروج',
            style: TextStyle(fontFamily: fTajawal, fontSize: 18.sp),
          ),
          content: Text(
            'انت متأكد انك عايز تسجل الخروج؟',
            style: TextStyle(fontFamily: fTajawal, fontSize: 15.sp),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                'الغاء',
                style: TextStyle(
                  fontFamily: fTajawal,
                  fontSize: 18.sp,
                  color: primaryColor,
                ),
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Close the dialog only
              },
            ),
            TextButton(
              child: Text(
                'تسجيل خروج',
                style: TextStyle(
                  color: Colors.red,
                  fontFamily: fTajawal,
                  fontSize: 18.sp,
                ),
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Close the dialog
                // Call the cubit method responsible for logout API call and clearing token
                context.read<LogoutCubit>().logout();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.white, // Changed background for better contrast with container
      appBar: AppBar(
        title: Text(
          'الملف الشخصي',
          style: TextStyle(
            fontFamily: fTajawal,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent, // Make AppBar transparent
        elevation: 0, // Remove shadow
        leading: IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.white),
          onPressed: () {
            /* TODO: Navigate to notifications */
          },
        ),
        // Apply gradient background to AppBar
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [secondaryColor, primaryColor],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
        ),
        actions: [
          // Refresh button to reload profile details
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'تحديث البروفايل',
            onPressed: () {
              // Clear controllers to force reload from cubit state
              _usernameController.clear();
              _emailController.clear();
              _initialImageUrl = null; // Reset initial image
              setState(() {}); // Trigger rebuild to show loading
              context.read<ProfileDetailsCubit>().fetchProfileDetails();
            },
          ),
        ],
      ),
      // Use MultiBlocListener to react to state changes from Update and Logout Cubits
      body: MultiBlocListener(
        listeners: [
          // Listener for profile update results
          BlocListener<UpdateProfileCubit, UpdateProfileState>(
            listener: (context, updateState) {
              if (updateState is UpdateProfileSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      updateState.updateEntity.message,
                      style: TextStyle(fontFamily: fTajawal, fontSize: 18.sp),
                    ),
                    backgroundColor: primaryColor,
                  ),
                );
                // Refresh the displayed data by calling the ProfileDetailsCubit again
                context.read<ProfileDetailsCubit>().fetchProfileDetails();
                setState(
                  () => _imageFile = null,
                ); // Clear the selected image preview
              } else if (updateState is UpdateProfileFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      updateState.errorMessage,
                      style: TextStyle(fontFamily: fTajawal, fontSize: 18.sp),
                    ),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
          // Listener for logout results
          BlocListener<LogoutCubit, LogoutState>(
            listener: (context, logoutState) {
              if (logoutState is LogoutSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(logoutState.logoutEntity.message),
                    backgroundColor: primaryColor,
                  ),
                );
                // Navigate to Register screen and remove all previous screens from stack
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const RegisterScreen(),
                  ), // Navigate back to registration
                  (Route<dynamic> route) => false, // Clear navigation history
                );
              } else if (logoutState is LogoutFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      logoutState.errorMessage,
                      style: TextStyle(fontFamily: fTajawal, fontSize: 18.sp),
                    ),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
        ],
        // Use BlocConsumer for ProfileDetailsCubit to both listen (for populating form) and build the UI
        child: BlocConsumer<ProfileDetailsCubit, ProfileDetailsState>(
          listener: (context, profileState) {
            // When profile data loads successfully, populate the text fields
            if (profileState is ProfileDetailsSuccess) {
              final profile = profileState.profile;
              // Only update controllers if they are currently empty to avoid overwriting user edits
              if (_usernameController.text.isEmpty)
                _usernameController.text = profile.username;
              if (_emailController.text.isEmpty)
                _emailController.text = profile.email;
              // Store the initial image URL to display if the user doesn't pick a new one
              // Check _initialImageUrl == null to prevent overwriting if data reloads after an update error
              if (_initialImageUrl == null) {
                setState(() {
                  _initialImageUrl = profile.image;
                });
              }
            }
          },
          builder: (context, profileState) {
            // --- Loading State ---
            if (profileState is ProfileDetailsInitial ||
                profileState is ProfileDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            // --- Success State (Show the Form) ---
            else if (profileState is ProfileDetailsSuccess) {
              return Container(
                // Container for rounded corners matching AppBar style
                height: double.infinity, // Take full height below AppBar
                width: double.infinity, // Take full width
                decoration: const BoxDecoration(
                  color: Colors.white, // White background for the form area
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 20.h,
                  ), // Consistent padding
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.end, // Align labels to the right
                      children: [
                        // --- Form Fields ---
                        _buildLabel('اسم المستخدم'), // Username
                        _buildField(
                          _usernameController,
                          'أدخل اسم المستخدم',
                          validator:
                              (v) => v!.isEmpty ? 'اسم المستخدم مطلوب' : null,
                        ),
                        SizedBox(height: 12.h),

                        _buildLabel('البريد الإلكتروني'), // Email
                        _buildField(
                          _emailController,
                          'أدخل البريد الإلكتروني',
                          keyboardType: TextInputType.emailAddress,
                          validator:
                              (v) =>
                                  v!.isEmpty ? 'البريد الإلكتروني مطلوب' : null,
                        ),
                        SizedBox(height: 10.h),
                        _buildLabel("الصورة الشخصية"),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Stack(
                            alignment: Alignment.topLeft,
                            children: [
                              GestureDetector(
                                onTap: _showImageSourceDialog,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15.r),
                                  child:
                                      _imageFile != null
                                          ? Image.file(
                                            _imageFile!,
                                            width: 130.w,
                                            height: 130.h,
                                            fit: BoxFit.cover,
                                          )
                                          : Image.network(
                                            _initialImageUrl ??
                                                'https://via.placeholder.com/150',
                                            width: 280.w,
                                            height: 108.h,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, _) =>
                                                    Container(
                                                      width: 280.w,
                                                      height: 108.h,
                                                      color:
                                                          Colors.grey.shade300,
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 60.r,
                                                      ),
                                                    ),
                                          ),
                                ),
                              ),
                              Positioned(
                                top: 6,
                                left: 6,
                                child: GestureDetector(
                                  onTap: _showImageSourceDialog,
                                  child: CircleAvatar(
                                    radius: 14.r,
                                    backgroundColor: Colors.black54,
                                    child: Image.asset(
                                      'assets/camera.png',
                                      width: 14.w,
                                      height: 14.h,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        _buildLabel('كلمة المرور الحالية'), // Current Password
                        _buildPasswordField(
                          _currentPasswordController,
                          'أدخل كلمة المرور الحالية',
                          // This password IS required by the API to save any changes
                          validator:
                              (v) =>
                                  v!.isEmpty
                                      ? 'كلمة المرور الحالية مطلوبة للحفظ'
                                      : null,
                        ),
                        SizedBox(height: 12.h),

                        _buildLabel(
                          'كلمة المرور الجديدة (اختياري)',
                        ), // New Password
                        _buildPasswordField(
                          _newPasswordController,
                          'أدخل كلمة المرور الجديدة',
                          // Optional, no base validator needed here
                        ),
                        SizedBox(height: 12.h),

                        _buildLabel(
                          'تأكيد كلمة المرور الجديدة',
                        ), // Confirm New Password
                        _buildPasswordField(
                          _confirmNewPasswordController,
                          'أدخل تأكيد كلمة المرور',
                          // Validate only if new password is not empty
                          validator: (v) {
                            if (_newPasswordController.text.isNotEmpty &&
                                v != _newPasswordController.text) {
                              return 'كلمات المرور الجديدة غير متطابقة';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 30.h), // Space before save button
                        // --- Save Button ---
                        BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
                          builder: (context, updateState) {
                            return SizedBox(
                              width: double.infinity,
                              height: 45.h,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  elevation: 0,
                                  backgroundColor: Colors.transparent,
                                ),
                                onPressed:
                                    updateState is UpdateProfileLoading
                                        ? null
                                        : _submitUpdate, // Call submit function
                                child: Ink(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [secondaryColor, primaryColor],
                                      begin: Alignment.topRight,
                                      end: Alignment.bottomLeft,
                                    ),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Center(
                                    child:
                                        updateState is UpdateProfileLoading
                                            ? const SizedBox(
                                              width: 24,
                                              height: 24,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2.0,
                                              ),
                                            )
                                            : Text(
                                              'حفظ التغييرات',
                                              style: TextStyle(
                                                fontFamily: fTajawal,
                                                fontSize: 14.sp,
                                                color: Colors.white,
                                              ),
                                            ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 15.h), // Space before logout
                        // --- Logout Button ---
                        Center(
                          // Center the logout button
                          child: BlocBuilder<LogoutCubit, LogoutState>(
                            builder: (context, logoutState) {
                              if (logoutState is LogoutLoading) {
                                return const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.0),
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                );
                              }
                              return GestureDetector(
                                onTap:
                                    _confirmAndLogout, // Call confirmation dialog
                                child: Text(
                                  'تسجيل الخروج',
                                  style: TextStyle(
                                    fontFamily: fTajawal,
                                    fontSize: 13.sp,
                                    color: Colors.red,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Colors.red,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ), // Add some padding at the bottom
                      ],
                    ),
                  ),
                ),
              );
            }
            // --- Failure State ---
            else if (profileState is ProfileDetailsFailure) {
              return Center(
                /* ... Your Error Display with Retry Button ... */
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 50.r),
                    SizedBox(height: 10.h),
                    Text(
                      'حدث خطأ أثناء تحميل البيانات',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.red, fontSize: 16.sp),
                    ),
                    Text(
                      profileState.errorMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.red.shade400,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    ElevatedButton(
                      onPressed:
                          () =>
                              context
                                  .read<ProfileDetailsCubit>()
                                  .fetchProfileDetails(),
                      child: const Text("اعادة محاولة"),
                    ),
                  ],
                ),
              );
            }
            // --- Fallback State ---
            return const SizedBox.shrink(); // Or a default empty view
          },
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: 4.h,
          right: 4.w,
        ), // Added right padding
        child: Text(
          text,
          style: TextStyle(
            fontFamily: fTajawal,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String hint, {
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      // Use TextFormField directly
      controller: controller,
      style: TextStyle(
        fontFamily: fTajawal,
        fontSize: 13.sp,
        color: Colors.black87,
      ),
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: fTajawal,
          color: Colors.grey.shade600,
          fontSize: 12.sp,
        ),
        filled: true, // Add fill color
        fillColor: const Color(0xFFF0E6DE), // Your background color
        border: OutlineInputBorder(
          // Use outline border
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide.none, // No visible border line
        ),
        enabledBorder: OutlineInputBorder(
          // Border when enabled
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          // Border when focused
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(
            color: primaryColor,
            width: 1.5,
          ), // Highlight border on focus
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      ),
    );
  }

  Widget _buildPasswordField(
    TextEditingController controller,
    String hint, {
    String? Function(String?)? validator,
  }) {
    // Manages the obscure state locally within the build method scope
    bool obscure = true;
    // Use StatefulBuilder to manage the obscure state internally
    return StatefulBuilder(
      builder: (context, setStateBuilder) {
        return TextFormField(
          // Use TextFormField directly
          controller: controller,
          obscureText: obscure,
          style: TextStyle(
            fontFamily: fTajawal,
            fontSize: 13.sp,
            color: Colors.black87,
          ),
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontFamily: fTajawal,
              color: Colors.grey.shade600,
              fontSize: 12.sp,
            ),
            filled: true,
            fillColor: const Color(0xFFF0E6DE),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: primaryColor, width: 1.5),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            // Toggle visibility icon
            suffixIcon: IconButton(
              icon: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey.shade700,
                size: 18.sp,
              ),
              onPressed: () {
                // Use the specific setState from StatefulBuilder to update only this widget
                setStateBuilder(() => obscure = !obscure);
              },
            ),
          ),
        );
      },
    );
  }
} // End of _ProfileDetailsViewState
