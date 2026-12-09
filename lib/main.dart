import 'dart:async';

import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:menafn/shared/DioHelper.dart';
import 'package:menafn/shared/bloc_observer.dart';
import 'modules/checkupdate/check_update_forandroid.dart';
import 'package:menafn/layout/news_app/news_layout.dart';
import 'package:menafn/modules/bottomnav/bottomnav.dart';

void main() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    Bloc.observer = MyBlocObserver();

    try {
      DioHelper.init();
    } catch (e, stack) {
      debugPrint('DioHelper init error: $e\n$stack');
    }

    // try {
    //   await MobileAds.instance.initialize();
    // } catch (e, stack) {
    //   debugPrint('MobileAds init error: $e\n$stack');
    // }

    runApp(MyApp());
  }, (error, stack) {
    debugPrint('Uncaught startup error: $error\n$stack');
  });
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowMaterialGrid: false,
      theme: ThemeData(
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xff88db52),
          backgroundColor: Colors.white,
          elevation: 20.0,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: const Color(0xff88db52),
            statusBarIconBrightness: Brightness.light,
          ),
          backgroundColor: const Color(0xff88db52),
          elevation: 0.0,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: AnimatedSplashScreen(
        splash: Image.asset(
          'images/menafn_logo.png',
          height: 31,
        ),
        duration: 3000,
        // nextScreen: update(),
        // nextScreen: NewsLayout(),
        nextScreen: bottomNav(),
        splashTransition: SplashTransition.fadeTransition,
        backgroundColor: const Color(0xff88db52),
      ),
    );
  }
}