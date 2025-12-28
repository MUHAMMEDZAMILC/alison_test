import 'package:alison_test/screens/auth/provider/login_provider.dart';
import 'package:alison_test/screens/bottomnav/view/bottonnav_screen.dart';
import 'package:alison_test/screens/home/view/home_screen.dart';
import 'package:alison_test/utils/contants/app_color.dart';
import 'package:alison_test/utils/contants/app_dimensions.dart';
import 'package:alison_test/utils/extension/space_ext.dart';
import 'package:alison_test/utils/helper/help_screensize.dart';
import 'package:alison_test/utils/helper/helper_pagenavigator.dart';
import 'package:alison_test/utils/helper/helper_validators.dart';
import 'package:alison_test/widgets/app_svg.dart';
import 'package:alison_test/widgets/app_text.dart';
import 'package:alison_test/widgets/app_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../widgets/app_assetimage.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/apprichtext.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController usernameCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
   AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: ScreenUtils.screenWidth,
        height: ScreenUtils.screenHeight,
        child: SingleChildScrollView(
          child: Form(
            key: loginFormKey,
             autovalidateMode: _autovalidateMode,
            child: Column(
              children: [
               AppAssetImage(imagename: 'login_img.png',width: 390.w,height: 390.h,),
                27.hBox,
               Padding(
                 padding:  EdgeInsets.all(AppDimensions.defaultpadding),
                 child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(text: 'Login',weight: FontWeight.w600,size: 30.sp,color: AppColors.textPrimary,),
                    20.hBox,
                    AppText(text: 'Emial Address',weight: FontWeight.w500,size: 16.sp,color: AppColors.textPrimary,),
                    10.hBox,
                    AppTextField(controller: usernameCtrl,hintText: 'Email Address',validator:(value) =>  Validators.validateEmail(value),label: 'Email Address',filledColor: AppColors.white,borderColor: AppColors.white,),
                    20.hBox,
                    AppText(text: 'Password',weight: FontWeight.w500,size: 16.sp,color: AppColors.textPrimary,),
                    10.hBox,
                    AppTextField(controller: passwordCtrl,hintText: 'Password',
                    obscureText: true,
                    maxline: 1,
                    validator:(value) =>  Validators.requiredField(value,fieldName: 'Password'),label: 'Password',filledColor: AppColors.white,borderColor: AppColors.white,suffixIcon: Padding(
                      padding:  EdgeInsets.all(13.h),
                      child: AppSvg(assetName: 'eyeIcon',width: 24.w,height: 24.h,),
                    ),),
                    20.hBox,
                    Align(
                      alignment: Alignment.centerRight,
                      child: AppText(text: 'Forgot Password?',weight: FontWeight.w400,size: 14.sp,decoration: TextDecoration.underline,deccolor: AppColors.textPrimary,)),
                      20.hBox,
                      AppButton(
                        isValid: true,
                        isLoading: context.watch<LoginProvider>().isbtnLoading,
                        onPressed: ()async{

                          if (loginFormKey.currentState!.validate()) {
                            await context.read<LoginProvider>().loginUser(usernameCtrl.text.trim(), passwordCtrl.text.trim());
                          }else{
                             setState(() {
                        _autovalidateMode = AutovalidateMode.onUserInteraction;
                      });
                          }
                         
                        },
                        width: ScreenUtils.screenWidth,
                        height: 56.h,
                        child: AppText(text: 'Login',size: 16.sp,weight: FontWeight.w600,color: AppColors.white,),
                      ),
                      20.hBox,
                      Align(
                        alignment: Alignment.center,
                        child: AppRichText(
                          normalText: "Don't have an account? ",
                          richText: 'Sign Up',
                          richFontWeight: FontWeight.w500,
                          normalFontWeight: FontWeight.w400,
                          richtextdec: TextDecoration.underline,
                        ),
                      ),
                      34.hBox
                  ],
                 ),
               )
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}