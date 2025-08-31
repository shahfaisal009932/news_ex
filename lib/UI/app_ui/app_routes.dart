import 'package:flutter/widgets.dart';
import 'package:news_app/UI/app_ui/Splash_page.dart';
//import 'package:news_app/UI/home.dart';
import 'package:news_app/UI/app_ui/home_page.dart';

class AppRoutes {
  static const String SPLASHPAGE = "/";
  static const String HOMEPAGE = "/home";
  //static const String HOME = "/home";

  static Map<String, Widget Function(BuildContext)> pageRoutes() => {
    SPLASHPAGE: (_) => SplashPage(),
    HOMEPAGE: (_) => HomePage(),
    //HOME: (_) => Home(),
  };
}
