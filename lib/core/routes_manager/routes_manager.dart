import 'package:flutter/material.dart';
import '../../features/main_layout/main_layout.dart';
import '../../features/splash/spalsh.dart';
import '../../features/sura_details/sura_details_screen.dart';

class RoutesManager{
  static const String splash = "/splash";
  static const String onBoarding = "/onBoarding";
  static const String mainLayout = "/mainLayout";
  static const String suraDetails = "/suraDetails";

  static Map<String, WidgetBuilder> routes ={
    splash : (context)=>Splash(),
    mainLayout : (context)=>MainLayout(),
    suraDetails : (context)=>SuraDetailsScreen(),
  };

}