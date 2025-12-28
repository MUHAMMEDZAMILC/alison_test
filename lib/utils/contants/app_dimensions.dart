import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDimensions {

  static  double defaultpadding = 15.h;
  static  double padding = 8.h;
  static  double paddingSmall = padding / 2;
  static  double paddingLarge = padding * 2;
  static  double paddingXL = padding * 4;
  static  double paddingTiny = paddingSmall / 2;
  static  double padding26 = 26.h;
  static  double padding20 = 20.h;
  static  double padding17 = 17.h;
  static  double padding18 = 18.h;

  static final defgap = SizedBox(height: defaultpadding.w);
  static final defgapHorizontal = SizedBox(width: defaultpadding.w);
  static final gap = SizedBox(height: padding.w);
  static final gapXL = SizedBox(height: paddingXL.w);
  static final textfieldGap = SizedBox(height: padding26.w);
  static final gapLarge = SizedBox(height: paddingLarge.w);
  static final gapLarge18 = SizedBox(height: 18.w);
  static final gapSmall = SizedBox(height: paddingSmall.w);
  static final gap5 = SizedBox(height: 5.h);
  static final gap10 = SizedBox(height: 10.h);
  static final gap13 = SizedBox(height: 13.h);
  static final gap11 = SizedBox(height: 11.h);
  static final gap16 = SizedBox(height: 16.h);
  static final gap21 = SizedBox(height: 21.h);
  static final gap26 = SizedBox(height: 26.h);
  static final gap20 = SizedBox(height: 20.h);
  static final gap24 = SizedBox(height: 24.h);
  static final gap30 = SizedBox(height: 30.h);
  static final gap35 = SizedBox(height: 35.h);
  static final gap40 = SizedBox(height: 40.h);
  static final gap50 = SizedBox(height: 50.h);
  static final gap60 = SizedBox(height: 60.h);

  static final gapTiny = SizedBox(height: paddingTiny.h);

  static final gapHorizontal = SizedBox(width: padding.w);
  static final gapHorizontalLarge = SizedBox(width: paddingLarge.w);
  static final gapHorizontalXl = SizedBox(width: paddingXL.w);
  static final gapHorizontalSmall = SizedBox(width: paddingSmall.w);
  static final gapHorizontalTiny = SizedBox(width: paddingTiny.w);
  static final gapHorizontal20 = SizedBox(width: padding20);
  static final gapHorizontal13 = SizedBox(width: 10.w);

  static final double screenpadding = 24.w;
  static double screenpaddingmini = 16.w;
  static EdgeInsets screenPadHori16 = EdgeInsets.symmetric(
    horizontal: screenpaddingmini,
  );

  static const Duration animationDuration = Duration(seconds: 1);
}
