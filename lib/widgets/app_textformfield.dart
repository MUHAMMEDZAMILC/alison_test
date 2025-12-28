
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/contants/app_color.dart';
import 'app_text.dart';

class AppTextField extends StatelessWidget {
  final String? label;
  final String? hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText, readonly;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextStyle? hintStyle;
  final Color? borderColor;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxline;
  final Function()? onTap;
  final Color? filledColor;
  final String? prefixText;
  final double verticalpadding;
  const AppTextField({
    super.key,
    this.label,
    this.onTap,
    this.hintText,
    required this.controller,
    this.inputFormatters,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.readonly = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.hintStyle,
    this.borderColor,
    this.maxline,
    this.filledColor,
    this.prefixText,
    this.verticalpadding = 0,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onTap: onTap,
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxline,
      readOnly: readonly,
      inputFormatters: inputFormatters,
      style: TextStyle(fontSize: 14.sp, color: AppColors.textfeilddata,fontFamily: 'Lufga',fontWeight: FontWeight.w400),
      validator: validator,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        label: label != null && label != ''
            ? AppText(text: label ?? '', size: 10.sp, color: AppColors.primary)
            : null,
        hintText: hintText,
        hintStyle:
            hintStyle ?? TextStyle(color: AppColors.hintcolor, fontSize: 11.sp),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: verticalpadding,
        ),
        filled: true,
        fillColor: filledColor ?? Colors.white,
        prefixText: prefixText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: borderColor ?? AppColors.borderColor,
            width: 0.8,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: borderColor ?? AppColors.borderColor,
            width: 0.8,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(color: AppColors.red, width: 0.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: borderColor ?? AppColors.primary,
            width: 1.2,
          ),
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
