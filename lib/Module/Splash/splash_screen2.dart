import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';

class SplashScreen2 extends StatefulWidget {
  const SplashScreen2({super.key});

  @override
  State<SplashScreen2> createState() => _SplashScreen2State();
}

class _SplashScreen2State extends State<SplashScreen2> {
  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge,
        overlays: [SystemUiOverlay.bottom]);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
    );
    super.initState();
    // Future.delayed(const Duration(seconds: 10), (() {
    //   Navigator.pushReplacementNamed(context, '/on_boarding_screen');
    // }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(
              "assets/images/Homepage.svg",
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
            ),
            Image.asset(
              'assets/images/Rectangle1.png',
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
            ),
            Stack(
              alignment: Alignment.bottomLeft,
              children: [
                Image.asset(
                  'assets/images/Rectangle2.png',
                  fit: BoxFit.cover,
                  height: double.infinity,
                  width: double.infinity,
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 40.w,
                    bottom: 219.h,
                    top: 39.1.h,
                  ),
                  child: Text(
                    'Welcome to',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontFamily: 'CenturyGothic',
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: 169.h,
                    left: 37.w,
                  ),
                  child: Image.asset(
                    'assets/images/Loca key.png',
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 40.w,
                    bottom: 100.h,
                  ),
                  child: Text(
                    'the best plant e-commerce & online store app of\nthe century for your needs !',
                    textAlign: TextAlign.start,
                    maxLines: 2,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: 78.h,
                    left: 306.w,
                  ),
                  child: CustomButton(
                    height: 42,
                    width: 42,
                    childWidget: const Icon(Icons.arrow_forward),
                    backgroundColor:const Color(0xffFF7A18),
                    shape: const CircleBorder(),
                    onpressed: ()=>Navigator.pushReplacementNamed(
                    context,
                    '/on_boarding_screen'
                  ),
                  ),
                ),
                Center(
                  child: SvgPicture.asset(
                    "assets/images/logoSplash2.svg",
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}
