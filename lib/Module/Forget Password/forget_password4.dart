import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';

class ForgetPasswordScreen4 extends StatefulWidget {
  const ForgetPasswordScreen4({super.key});

  @override
  State<ForgetPasswordScreen4> createState() => _ForgetPasswordScreen4State();
}

class _ForgetPasswordScreen4State extends State<ForgetPasswordScreen4> {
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        title: Text(
          'forgot password',
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(
            color: const Color(0xff140606),
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(top: 32.h, start: 20.w, end: 20.w),
        child: Column(
          children: [
            Container(
                width: 335.w,
                child: Image.asset(
                  'assets/images/forget4.png',
                  fit: BoxFit.fill,
                )),
            SizedBox(
              height: 50.8.h,
            ),
            Container(
                width: 237.w,
                height: 250.46.h,
                child: Image.asset(
                  'assets/images/forgetPassword.png',
                  fit: BoxFit.fill,
                )),
            SizedBox(
              height: 31.8.h,
            ),
            Text(
              'Password set successfully',
              textAlign: TextAlign.center,
              style: GoogleFonts.cairo(
                color: const Color(0xff090909),
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'You have to log in again\nTo continue inside the store',
              textAlign: TextAlign.center,
              style: GoogleFonts.cairo(
                color: const Color(0xff707070),
                fontSize: 12.sp,
              ),
            ),
            SizedBox(
              height: 21.h,
            ),
            Container(
              width: 335.w,
              height: 47.h,
              child: CustomButton(
                onpressed: () {
                  Navigator.pushNamed(context, '/sign_in_screen');
                },
                backgroundColor: const Color(0xffFF7A18),
                childWidget: Text(
                  'Continue Sign in',
                  style: GoogleFonts.cairo(
                    color: const Color(0xffFFFFFF),
                    fontSize: 15.sp,
                  ),
                ),
                width: 335.w,
                height: 47.h,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
