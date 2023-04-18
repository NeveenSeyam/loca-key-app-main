import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';

class ForgetPasswordScreen extends StatefulWidget {
  ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  late TextEditingController _emailController;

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
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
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
        leading: Icon(
          Icons.arrow_back,
          color: Colors.black,
        ),
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(top: 32.h, start: 20.w, end: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                width: 335.w,
                child: Image.asset(
                  'assets/images/forget1.png',
                  fit: BoxFit.fill,
                )),
            SizedBox(
              height: 32.h,
            ),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xffFFFFFF),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(
                    width: 1,
                    color: Color(0xffD6DCE0),
                  ),
                ),
                labelText: 'Enter your email',
                labelStyle: GoogleFonts.cairo(
                  color: const Color(0xffB1B5BD),
                  fontSize: 15.sp,
                ),
                errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 1)),
              ),
            ),
            SizedBox(
              height: 8.h,
            ),
            Text(
              'Verification code will be sent to your email',
              textAlign: TextAlign.start,
              style: GoogleFonts.cairo(
                color: Color.fromARGB(255, 126, 127, 128),
                fontSize: 13.sp,
              ),
            ),
            SizedBox(
              height: 75.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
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
                      Navigator.pushNamed(context, '/forget_password_screen2');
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
                    backgroundColor: Color.fromARGB(255, 182, 184, 186),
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
