import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';
import 'package:pinput/pinput.dart';

class ForgetPasswordScreen2 extends StatefulWidget {
  const ForgetPasswordScreen2({super.key});

  @override
  State<ForgetPasswordScreen2> createState() => _ForgetPasswordScreen2State();
}

class _ForgetPasswordScreen2State extends State<ForgetPasswordScreen2> {
  final pinController = TextEditingController();
  final defaultPinTheme = PinTheme(
    width: 55.w,
    height: 55.h,
    margin: EdgeInsets.all(10),
    textStyle: const TextStyle(
      fontSize: 32,
      color: Color.fromRGBO(30, 60, 87, 1),
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey),
    ),
  );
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                width: 335.w,
                child: Image.asset(
                  'assets/images/forget2.png',
                  fit: BoxFit.fill,
                )),
            SizedBox(
              height: 32.h,
            ),
            Container(
              width: 335.w,
              child: Pinput(
                length: 4,
                // pinContentAlignment: Alignment.center,
                obscureText: true, defaultPinTheme: defaultPinTheme,

                closeKeyboardWhenCompleted: true,
                textInputAction: TextInputAction.next,
              ),
            ),
            SizedBox(
              height: 13.8.h,
            ),
            Text(
              'Code was send your email',
              textAlign: TextAlign.start,
              style: GoogleFonts.cairo(
                color: const Color(0xff140606),
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'aalustath01@gmail.com',
              textAlign: TextAlign.center,
              style: GoogleFonts.cairo(
                color: const Color(0xffF57A38),
                fontSize: 11.sp,
              ),
            ),
            SizedBox(
              height: 32.2.h,
            ),
            Row(
              children: [
                Container(
                  width: 164.w,
                  height: 45.h,
                  child: CustomButton(
                    backgroundColor: const Color(0xffF57A38),
                    childWidget: Text(
                      'Next',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.cairo(
                        color: const Color(0xffFFFFFF),
                        fontSize: 15.sp,
                      ),
                    ),
                    height: 45.h,
                    width: 164.w,
                    onpressed: () {
                      Navigator.pushNamed(context, '/forget_password_screen3');
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                SizedBox(
                  width: 7.w,
                ),
                Container(
                  width: 164.w,
                  height: 45.h,
                  child: CustomButton(
                    backgroundColor: const Color(0xffE7E8EB),
                    childWidget: Text(
                      'Cancel',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.cairo(
                        color: const Color(0xffFFFFFF),
                        fontSize: 15.sp,
                      ),
                    ),
                    height: 45.h,
                    width: 164.w,
                    onpressed: () {
                      Navigator.pushNamed(context, '/sign_in_screen');
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
