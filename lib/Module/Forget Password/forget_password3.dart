import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';

class ForgetPasswordScreen3 extends StatefulWidget {
  const ForgetPasswordScreen3({super.key});

  @override
  State<ForgetPasswordScreen3> createState() => _ForgetPasswordScreen3State();
}

class _ForgetPasswordScreen3State extends State<ForgetPasswordScreen3> {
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
                  'assets/images/forget3.png',
                  fit: BoxFit.fill,
                )),
            SizedBox(
              height: 30.h,
            ),
            TextFormField(
              keyboardType: TextInputType.visiblePassword,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'New Password',
                hintStyle: GoogleFonts.cairo(
                  color: const Color(0xffC7C7C7),
                  fontSize: 15.sp,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    width: 1,
                    color: Color(0xffD6DCE0),
                  ),
                ),
                errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 1)),
                filled: true,
                fillColor: const Color(0xffFFFFFF),
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            TextFormField(
              keyboardType: TextInputType.visiblePassword,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Retype the new password',
                hintStyle: GoogleFonts.cairo(
                  color: const Color(0xffC7C7C7),
                  fontSize: 15.sp,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    width: 1,
                    color: Color(0xffD6DCE0),
                  ),
                ),
                errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 1)),
                filled: true,
                fillColor: const Color(0xffFFFFFF),
              ),
            ),
            SizedBox(
              height: 49.h,
            ),
            Container(
              width: 335.w,
              height: 47.h,
              child: CustomButton(
                onpressed: () {
                  Navigator.pushNamed(context, '/forget_password_screen4');
                },
                backgroundColor: const Color(0xffFF7A18),
                childWidget: Text(
                  'Save',
                  style: GoogleFonts.cairo(
                    color: const Color(0xffFFFFFF),
                    fontSize: 15.sp,
                  ),
                ),
                width: 335.w,
                height: 45.h,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
