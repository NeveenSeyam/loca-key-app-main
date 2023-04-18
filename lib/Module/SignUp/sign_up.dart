import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';
import 'package:loca_key_app/Widgets/horizontal_or_line.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class SingUpScreen extends StatefulWidget {
  const SingUpScreen({super.key});

  @override
  State<SingUpScreen> createState() => _SingUpScreenState();
}

class _SingUpScreenState extends State<SingUpScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _secondNameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  String? _firstNameErrorValu;
  String? _secondNameErrorValu;
  String? _emailErrorValu;
  String? _passwordErrorValu;
  FocusNode focusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey();
  bool isFocused = false;
  bool _isSecure = true;
  String initialCountry = 'NG';
  PhoneNumber number = PhoneNumber(isoCode: 'NG');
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
    _firstNameController = TextEditingController();
    _secondNameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() => isFocused = !isFocused);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _secondNameController.dispose();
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

  void performLogin() {
    if (checkData()) login();
  }

  bool checkData() {
    if (_firstNameController.text.isNotEmpty &&
        _secondNameController.text.isNotEmpty &&
        _emailController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty) {
      _controllErrorValue();
      return true;
    }
    _controllErrorValue();
    //      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Error, enter required data!'),
    //   backgroundColor: Colors.red,
    //   duration: Duration(seconds: 3),
    //   dismissDirection: DismissDirection.horizontal,
    // ));
    return false;
  }

  void login() {}
  void _controllErrorValue() {
    setState(() {
      _firstNameController.text.isEmpty ? 'Fist Name is required' : null;
      _secondNameController.text.isEmpty ? 'Second Name is required' : null;
      _emailController.text.isEmpty ? 'Email is required' : null;
      _passwordController.text.isEmpty ? 'Password is required' : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        title: Text(
          'Sign Up',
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
                  Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    Container(
                      width: 163.w,
                      height: 45.h,
                      child: TextFormField(
                        controller: _firstNameController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xffF3F5F7),
                          hintText: 'First name',
                          hintStyle: GoogleFonts.cairo(
                            color: const Color(0xffB1B5BD),
                            fontSize: 15.sp,
                          ),
                          errorText: _firstNameErrorValu,
                          errorStyle: GoogleFonts.cairo(
                            color:  Colors.black,
                            fontSize: 15.sp,
                          ),
                          errorMaxLines: 1,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none,
                          ),
                          errorBorder: const OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.red, width: 1)),
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      width: 163.w,
                      height: 45.h,
                      child: TextFormField(
                        controller: _firstNameController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xffF3F5F7),
                          hintText: 'second name',
                          hintStyle: GoogleFonts.cairo(
                            color: const Color(0xffB1B5BD),
                            fontSize: 15.sp,
                          ),
                          errorText: _secondNameErrorValu,
                          errorStyle: GoogleFonts.cairo(
                            color:  Colors.black,
                            fontSize: 15.sp,
                          ),
                          errorMaxLines: 1,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none,
                          ),
                          errorBorder: const OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.red, width: 1)),
                        ),
                      ),
                    ),
                  ]),
                  SizedBox(
                    height: 19.h,
                  ),
                  SizedBox(
                    width: 334.w,
                    height:45.h,
                    child: TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xffF3F5F7),
                        hintText: 'Enter your email',
                        hintStyle: GoogleFonts.cairo(
                          color: const Color(0xffB1B5BD),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w300,
                        ),
                        errorText: _emailErrorValu,
                            errorStyle: GoogleFonts.cairo(
                              color:  Colors.black,
                              fontSize: 15.sp,
                            ),
                            errorMaxLines: 1,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide.none,
                        ),
                        errorBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red, width: 1)),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 19.h,
                  ),
                  // country picker
                  
                  SizedBox(
                    height: 19.h,
                  ),
                  TextFormField(
                    controller: _passwordController,
                    // focusNode: focusNode,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: _isSecure,
                    decoration: InputDecoration(
                      hintText: 'Enter Password',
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
              height: 40.h,
            ),
            CustomButton(
              onpressed: () => showDialog(
                context: context, 
                builder:(BuildContext context)  =>AlertDialog(
                  title:const Text(
                  'Running...',
                  textAlign: TextAlign.center,
                  ),
                  
          titleTextStyle: GoogleFonts.cairo(
            color: const Color(0xffF57A38),
            fontSize: 28.sp,
            fontWeight: FontWeight.w600,
          ),
          
          content: const Text(
                  'Create an account',
                  textAlign: TextAlign.center,
          
                  ),
                   contentTextStyle: GoogleFonts.cairo(
            color: const Color(0xff140606),
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
          actions:const [
             CircularProgressIndicator(
                    color: Color(0xffF57A38),
                    ),
          ],
          actionsAlignment:MainAxisAlignment.center ,
          ),
          ),
  
              backgroundColor: const Color(0xffFF7A18),
              childWidget: Text(
                'Sign up',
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
                  'you have an account?',
                  style: GoogleFonts.cairo(
                    color: const Color(0xff000000),
                    fontSize: 13.sp,
                  ),
                ),
                TextButton(
                  child: Text(
                    'Sign in',
                    style: GoogleFonts.cairo(
                      color: const Color(0xffF57A38),
                      fontSize: 13.sp,
                    ),
                  ),
                  onPressed: () =>
                      //signIn screen
                      Navigator.pop(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
