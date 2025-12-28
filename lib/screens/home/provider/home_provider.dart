import 'dart:developer';

import 'package:alison_test/screens/home/model/homedata_model.dart';
import 'package:alison_test/services/api/api_urls.dart';
import 'package:alison_test/services/api_service.dart';
import 'package:alison_test/utils/dynamic/app_variables.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  

  bool ispageLoading = false;
  void setPageLoading(bool val) {
    ispageLoading = val;
    notifyListeners();
  }
  HomedataModel? homedata; 

  Future<void> gethomeData() async {
    setPageLoading(true);
    try {
      var formdata = FormData.fromMap({
        'id': Appvariables.userId,
        'token': Appvariables.accessToken
      });
      var res = await ApiDio.call(endPoint: ApiUrls.homedataUrl, method: Method.post,body: formdata);
      if (res!=null && res['error']!=true) {
        homedata = HomedataModel.fromJson(res['data']);
      }else{
        log(res?['msg']);
      }
      
    } catch (e) {
      log('Something wrong $e');
    }finally{
      setPageLoading(false);
    }
  }
}