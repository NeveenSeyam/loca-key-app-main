import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';
import 'package:loca_key_app/Widgets/horizontal_or_line.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  FocusNode focusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey();
  bool isFocused = false;
  bool _isSecure = true;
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
    _passwordController = TextEditingController();
    focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() => isFocused = !isFocused);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // This function is triggered when the "Save" button is pressed
  void _saveForm() {
    final bool isValid = _formKey.currentState!.validate();
    if (isValid) {
      if (kDebugMode) {
        print('Got a valid input');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        title: Text(
          'Sign in',
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(
            color: const Color(0xff140606),
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(top: 28.h, start: 20.w, end: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome Back',
                textAlign: TextAlign.start,
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam\n nonumy eirmod tempor invidunt ut labore et dolore',
                textAlign: TextAlign.start,
                maxLines: 2,
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                height: 32.h,
              ),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      // focusNode: focusNode,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xffF3F5F7),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Color(0xffD6DCE0),
                          ),
                        ),
                        labelText: 'Enter your email',
                        labelStyle: GoogleFonts.cairo(
                          color: const Color(0xffB1B5BD),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w300,
                        ),
                        errorBorder: const OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.red, width: 1)),
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          color: Color(0xff9F9F9F),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 18.h,
                    ),
                    TextFormField(
                      controller: _passwordController,
                      // focusNode: focusNode,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: _isSecure,
                      decoration: InputDecoration(
                        labelText: 'Enter Password',
                        labelStyle: GoogleFonts.cairo(
                          color: const Color(0xffB1B5BD),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w300,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Color(0xffD6DCE0),
                          ),
                        ),
                        errorBorder: const OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.red, width: 1)),
                        filled: true,
                        fillColor: const Color(0xffF3F5F7),
                        prefixIcon: const Icon(
                          Icons.lock_outline_rounded,
                          color: Color(0xff9F9F9F),
                        ),
                        suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _isSecure = !_isSecure;
                              });
                            },
                            icon: _isSecure
                                ? const Icon(Icons.visibility)
                                : const Icon(Icons.visibility_off)),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/forget_password_screen'),
                child: Text(
                  'forgot password?',
                  textAlign: TextAlign.start,
                  style: GoogleFonts.cairo(
                    color: const Color(0xffB1B5BD),
                    fontSize: 12.sp,
                  ),
                ),
              ),
              SizedBox(
                height: 18.h,
              ),
              CustomButton(
                onpressed: () {
                  Navigator.pushNamed(context, '/home_navegation_screen');
                },
                backgroundColor: const Color(0xffFF7A18),
                childWidget: Text(
                  'Sign in',
                  style: GoogleFonts.cairo(
                    color: const Color(0xffFFFFFF),
                    fontSize: 15.sp,
                  ),
                ),
                width: 335,
                height: 45,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              SizedBox(
                height: 18.h,
              ),
              const HorizontalOrLine(
                label: 'OR',
              ),
              SizedBox(
                height: 18.h,
              ),
              CustomButton(
                onpressed: () {},
                backgroundColor: const Color(0xffE7E8EB),
                childWidget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/Google_Logo.png'),
                    SizedBox(
                      width: 26.5.w,
                    ),
                    Text(
                      'Sign in with Google',
                      style: GoogleFonts.cairo(
                        color: const Color(0xff140606),
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
                width: 335,
                height: 45,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              CustomButton(
                onpressed: () {},
                backgroundColor: const Color(0xff19AFFF),
                childWidget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/facebook_logo.png'),
                    SizedBox(
                      width: 26.5.w,
                    ),
                    Text(
                      'Sign in with Facebook',
                      style: GoogleFonts.cairo(
                        color: const Color(0xffFFFFFF),
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
                width: 335,
                height: 45,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              SizedBox(
                height: 22.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'New here?',
                    style: GoogleFonts.cairo(
                      color: const Color(0xff000000),
                      fontSize: 13.sp,
                    ),
                  ),
                  TextButton(
                    child: Text(
                      'Create an account',
                      style: GoogleFonts.cairo(
                        color: const Color(0xffF57A38),
                        fontSize: 13.sp,
                      ),
                    ),
                    onPressed: () =>
                        //signup screen
                        Navigator.pushNamed(context, '/sign_up_screen'),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
