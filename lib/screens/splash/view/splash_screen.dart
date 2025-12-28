// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:alison_test/screens/auth/view/login_screen.dart';
import 'package:alison_test/screens/bottomnav/view/bottonnav_screen.dart';
import 'package:alison_test/services/sharedpref_service.dart';
import 'package:alison_test/utils/contants/app_color.dart';
import 'package:alison_test/utils/contants/app_prefconstant.dart';
import 'package:alison_test/utils/dynamic/app_variables.dart';
import 'package:alison_test/utils/helper/help_screensize.dart';
import 'package:alison_test/utils/helper/helper_pagenavigator.dart';
import 'package:alison_test/widgets/app_assetimage.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 2), () async{
      var token = await SharedPrefService.getstring(AppPrefConst.token);
      var userId = await SharedPrefService.getstring(AppPrefConst.userId);
      if (token!=null &&  token!='') {
        Appvariables.accessToken = token;
        Appvariables.userId = userId;
        setState(() {
          
        });
        Screen.openAsNewPage(context, BottonnavScreen());
      }else{
        Screen.openAsNewPage(context, LoginScreen());
      }
      
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.white,
        width: ScreenUtils.screenWidth,
        height: ScreenUtils.screenHeight,
        child: Center(
          child: AppAssetImage(imagename: 'logo.png'),
        ),
      ),
    );
  }
}