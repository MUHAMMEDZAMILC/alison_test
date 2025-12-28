import 'package:alison_test/app/myapp.dart';
import 'package:alison_test/services/sharedpref_service.dart';
import 'package:alison_test/utils/contants/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized();
     await dotenv.load(fileName: ".env");
     await SharedPrefService.init();
     _configureDeviceUI();
  runApp(MyApp());
}

Future<void> _configureDeviceUI() async {
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.bottom],
  );

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
}