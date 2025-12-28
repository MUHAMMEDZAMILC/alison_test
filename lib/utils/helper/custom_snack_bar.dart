import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum SnackBarType { success, error, warning, info }

class CustomSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    SnackBarType type = SnackBarType.info,
    Duration duration = const Duration(seconds: 2),
  }) {
    // Hide current snackbar
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    final colorData = _getSnackBarStyle(type);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        backgroundColor: Colors.transparent,
        duration: duration,
        content: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.8, end: 1),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          builder: (context, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: colorData['bgColor'],
              borderRadius: BorderRadius.circular(14.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18.r,
                  backgroundColor: colorData['iconBg'],
                  child: Icon(
                    colorData['icon'],
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Map<String, dynamic> _getSnackBarStyle(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return {
          'bgColor': const Color(0xFF22C55E),
          'icon': Icons.check_rounded,
          'iconBg': const Color(0xFF16A34A),
        };
      case SnackBarType.error:
        return {
          'bgColor': const Color(0xFFEF4444),
          'icon': Icons.error_outline_rounded,
          'iconBg': const Color(0xFFDC2626),
        };
      case SnackBarType.warning:
        return {
          'bgColor': const Color(0xFFF59E0B),
          'icon': Icons.warning_amber_rounded,
          'iconBg': const Color(0xFFD97706),
        };
      default:
        return {
          'bgColor': const Color(0xFF3B82F6),
          'icon': Icons.info_outline_rounded,
          'iconBg': const Color(0xFF2563EB),
        };
    }
  }
}
