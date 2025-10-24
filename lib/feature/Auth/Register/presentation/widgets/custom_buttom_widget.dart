import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // (بما إنك مستخدمها)

class CustomButtonWidget extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final double? height;
  final double? width;
  final bool isLoading;

  const CustomButtonWidget({
    Key? key,
    required this.text,
    required this.onTap,
    this.backgroundColor,
    this.height,
    this.width,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height ?? 50.h,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.amber,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child:
              isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(
                    text,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
        ),
      ),
    );
  }
}
