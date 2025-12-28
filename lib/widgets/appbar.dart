
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/contants/app_color.dart';
import '../utils/helper/helper_pagenavigator.dart';
import 'app_text.dart';

customAppBar(
  BuildContext context, {
  Color? bgColor,
  String? title,
  bool? showTitle,
  bool centerTitle = true,
  Color? textColor,
}) {
  return AppBar(
    title: showTitle == true
        ? Text(
            title ?? '',
            style: TextStyle(
              fontSize: 16.sp,
              fontFamily: 'Lufga',
              color: textColor ?? (centerTitle
                  ? AppColors.textfeilddata
                  : AppColors.black),
              fontWeight: FontWeight.w600,
            ),
          )
        : null,
    leading: IconButton(
      icon: Icon(Icons.arrow_back_ios_new_rounded, size: 25.sp),
      onPressed: () => Navigator.pop(context),
    ),
    centerTitle: centerTitle,
    elevation: 0,
    // Remove the shadow while scroll
    scrolledUnderElevation: 0,
    backgroundColor: bgColor ?? Colors.transparent,
    foregroundColor: Colors.black,
  );
}

class AppBarMn extends StatelessWidget implements PreferredSizeWidget {
  Widget? title;
  bool? titleonly = true, isback = false, iscentretitle = true;
  String? titlename;
  Widget? leading;
  List<Widget>? actions;
  Color? bgcolor, leadingiconcolor;
  double? height;
  double? toolbarHeight;
  PreferredSizeWidget? bottom;
  AppBarMn({
    super.key,
    this.titlename,
    this.bgcolor,
    this.title,
    this.titleonly,
    this.toolbarHeight,
    this.leading,
    this.actions,
    this.height,
    this.bottom,
    this.isback,
    this.iscentretitle = true,
    this.leadingiconcolor,
  });
  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: toolbarHeight,
      shadowColor: AppColors.transparent,
      backgroundColor: bgcolor ?? AppColors.background,
      scrolledUnderElevation: 0,
      elevation: 0,
      titleSpacing: 10,
      iconTheme: IconThemeData(
        color: leadingiconcolor ?? AppColors.black, //change your color here
      ),
      flexibleSpace: Container(decoration: const BoxDecoration()),
      centerTitle: iscentretitle ?? true,
      title: titleonly == true
          ? AppText(
              text: titlename ?? '',
              size: 16.h,
              letterspace: 0.4,
              weight: FontWeight.w600,
            )
          : (title ?? const SizedBox.shrink()),
      leading: isback == true
          ? InkWell(
              splashFactory: NoSplash.splashFactory,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent,
              splashColor: Colors.transparent,
              onTap: () {
                Screen.close(context);
              },
              child: Icon(
                Icons.arrow_back_ios_new,
                // ignore: deprecated_member_use
                color: AppColors.black,
              ),
            )
          : leading,
      actions: actions,
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 50.h);
}

class ApBarMnHmSc extends StatelessWidget implements PreferredSizeWidget {
  String? title;
  Widget? leading;
  Widget? titlewidget;
  List<Widget>? actions;
  ApBarMnHmSc({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.titlewidget,
  });
  @override
  Widget build(BuildContext context) {
    return AppBar(
      shadowColor: AppColors.transparent,
      titleSpacing: 10,
      elevation: 0,
      title: titlewidget ?? Text(title ?? ''),
      leading: leading,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
