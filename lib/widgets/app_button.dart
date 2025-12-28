
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../utils/contants/app_color.dart';
import '../utils/extension/space_ext.dart';
import '../utils/helper/help_screensize.dart';
import 'app_text.dart';

class AppButton extends StatelessWidget {
  AppButton({
    super.key,
    this.child,
    required this.onPressed,
    required this.isValid,
    this.btncolor,
    this.btntxt,
    this.fontsize,
    this.textcolor,
    this.buttonStyle,
    this.isLoading = false,
    this.height,
    this.width,
    this.borderradius,
  });
  Widget? child;
  String? btntxt;
  double? fontsize, borderradius;
  Color? btncolor, textcolor;
  Function() onPressed;
  ButtonStyle? buttonStyle;
  double? height, width;
  bool isValid, isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? ScreenUtils.screenWidth,
      height: height ?? 50.h,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ElevatedButton(
            style:
                buttonStyle ??
                ButtonStyle(
                  elevation: const WidgetStatePropertyAll(4),
                  padding: const WidgetStatePropertyAll(EdgeInsets.zero),
                  backgroundColor: WidgetStatePropertyAll(
                    btncolor ?? AppColors.buttonColor,
                  ),
                  shadowColor: const WidgetStatePropertyAll(
                    AppColors.transparent,
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(borderradius ?? 8.r),
                    ),
                  ),
                ),
            onPressed: isLoading ? null : onPressed,
            child: isLoading == false
                ? child ??
                      AppText(
                        text: btntxt ?? '',
                        color: textcolor ?? AppColors.white,
                        size: fontsize ?? 20.sp,
                        weight: FontWeight.w500,
                        letterspace: 0.4,
                      )
                : 0.hBox,
          ),
          isValid == true
              ? 0.hBox
              : ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      AppColors.white.withValues(alpha:  0.5),
                    ),
                    shadowColor: const WidgetStatePropertyAll(
                      AppColors.transparent,
                    ),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          borderradius ?? 8.r,
                        ),
                      ),
                    ),
                  ),
                  onPressed: () {},
                  child: AppText(text: ''),
                ),
          isLoading == false
              ? 0.hBox
              : ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      AppColors.buttonColor,
                    ),
                    shadowColor: const WidgetStatePropertyAll(
                      AppColors.transparent,
                    ),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          borderradius ?? 5.r,
                        ),
                      ),
                    ),
                  ),
                  onPressed: () {},
                  child: SpinKitThreeBounce(
                    color: Colors.white,
                    size: (height ?? 25) - 30,
                  ),
                ),
        ],
      ),
    );
  }
}
