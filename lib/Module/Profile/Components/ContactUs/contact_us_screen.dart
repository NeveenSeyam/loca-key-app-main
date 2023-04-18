import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  late TextEditingController _emailController;
  late TextEditingController _titleController;
  late TextEditingController _messageController;
  final GlobalKey<FormState> _formKey = GlobalKey();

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
    _titleController = TextEditingController();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0.0,
        backgroundColor: const Color(0xffFFFFFF),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20)),
        ),
        title: Text(
          'Contact us',
          style: GoogleFonts.cairo(
            color: const Color(0xff140606),
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding:
            EdgeInsetsDirectional.only(top: 19.1.h, start: 20.w, end: 20.w),
        child: Column(
          children: [
            Image.asset(
              'assets/images/ContactUs.png',
              width: 335.w,
              height: 210.08.h,
            ),
            SizedBox(
              height: 31.3.h,
            ),
            Form(
              key: _formKey,
              child: Column(children: [
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: GoogleFonts.cairo(
                      color: const Color(0xffB1B5BD),
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w300,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                    errorBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red, width: 1)),
                    filled: true,
                    fillColor: const Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                TextFormField(
                  controller: _titleController,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    hintText: 'Title',
                    hintStyle: GoogleFonts.cairo(
                      color: const Color(0xffB1B5BD),
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w300,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                    errorBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red, width: 1)),
                    filled: true,
                    fillColor: const Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                // message text field
                SizedBox(
                  width: 335.w,
                  height: 127.23.h,
                  child: TextFormField(
                    controller: _messageController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: 'your message',
                      hintStyle: GoogleFonts.cairo(
                        color: const Color(0xffB1B5BD),
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w300,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide.none,
                      ),
                      errorBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 1)),
                      filled: true,
                      fillColor: const Color(0xffFFFFFF),
                    ),
                  ),
                ),
              ]),
            ),
            SizedBox(
              height: 30.2.h,
            ),
            CustomButton(
              onpressed: () {},
              backgroundColor: const Color(0xffFF7A18),
              childWidget: Text(
                'Send',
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
          ],
        ),
      ),
    );
  }
}
