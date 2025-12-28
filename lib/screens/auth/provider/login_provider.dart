import 'dart:developer';

import 'package:alison_test/app/myapp.dart';
import 'package:alison_test/screens/auth/model/loginres_model.dart';
import 'package:alison_test/services/api/api_urls.dart';
import 'package:alison_test/services/api_service.dart';
import 'package:alison_test/services/sharedpref_service.dart';
import 'package:alison_test/utils/contants/app_prefconstant.dart';
import 'package:alison_test/utils/helper/custom_snack_bar.dart';
import 'package:alison_test/utils/helper/helper_pagenavigator.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../utils/dynamic/app_variables.dart';
import '../../bottomnav/view/bottonnav_screen.dart';

class LoginProvider extends ChangeNotifier {
  

  bool isbtnLoading = false;
  void setBtnLoading(bool val) {
    isbtnLoading = val;
    notifyListeners();
  }

  loginUser(String username, String password) async {
    setBtnLoading(true);
    try {
      var formData = FormData.fromMap({
        'email_phone': username,
        'password': password,
      });
      var res = await ApiDio.call(endPoint: ApiUrls.loginUrl, method: Method.post,body:formData );
      if(res!=null && res['error'] !=true){
        var data = LoginResponseModel.fromJson(res['data']);
        if (data.success==1) {
          SharedPrefService.save(key: AppPrefConst.userId, value: data.customerdata?.id);
          SharedPrefService.save(key: AppPrefConst.token, value: data.customerdata?.token);
          Appvariables.accessToken = data.customerdata?.token;
          Appvariables.userId = data.customerdata?.id;
          Screen.openAsNewPage(navigatorKey.currentContext!, BottonnavScreen());
        }else{
CustomSnackBar.show(navigatorKey.currentContext!, message: data.message?? 'Login Failed',type: SnackBarType.error);
        }
      }else{
        CustomSnackBar.show(navigatorKey.currentContext!, message: res?['msg']?? 'Login Failed',type: SnackBarType.error);


      }
    } catch (e) {
      CustomSnackBar.show(navigatorKey.currentContext!, message: 'Something went wrong!',type: SnackBarType.error);
      log('Something Wrogn');
    }finally{
      setBtnLoading(false);
    }
    
  }

}