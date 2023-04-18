import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loca_key_app/Module/Splash/splash_screen2.dart';

class SplashScreen1 extends StatefulWidget {
  const SplashScreen1({super.key});

  @override
  State<SplashScreen1> createState() => _SplashScreen1State();
}

class _SplashScreen1State extends State<SplashScreen1> {
  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge,
        overlays: [SystemUiOverlay.bottom]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ));
    super.initState();
    Future.delayed(const Duration(seconds: 3), (() {
      Navigator.pushReplacementNamed(context, '/splash_screen2');
    }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFF7A18),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Center(
              child: SvgPicture.asset(
                'assets/images/splashLogo.svg',
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                bottom: 69.h,
              ),
              child: SvgPicture.asset(
                'assets/images/copyRightText.svg',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
