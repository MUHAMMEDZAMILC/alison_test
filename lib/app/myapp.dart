import 'package:alison_test/screens/auth/provider/login_provider.dart';
import 'package:alison_test/screens/auth/view/login_screen.dart';
import 'package:alison_test/screens/home/provider/home_provider.dart';
import 'package:alison_test/screens/splash/view/splash_screen.dart';
import 'package:alison_test/utils/contants/app_color.dart';
import 'package:alison_test/utils/contants/app_constans.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
       designSize: MediaQuery.of(context).size.width > 600
          ? const Size(741, 1128)
          : const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => LoginProvider(),),
          ChangeNotifierProvider(create: (context) => HomeProvider(),),
        ],
        child: MaterialApp(
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          title: AppConstants.appName,
          theme: ThemeData(
            fontFamily: 'Lufga',
            scaffoldBackgroundColor: AppColors.scaffoldbgColor
          ),
          home: SplashScreen(),
          
        ),
      ),
    );
  }
}