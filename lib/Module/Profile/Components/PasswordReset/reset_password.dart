import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Widgets/custom_button.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  @override
  late TextEditingController _firstNameController;
  late TextEditingController _secondNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _adressController;
  String? _firstNameErrorValu;
  String? _secondNameErrorValu;
  String? _emailErrorValu;
  String? _phoneErrorValu;
  String? _adressErrorValu;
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
    _firstNameController = TextEditingController();
    _secondNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _adressController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _secondNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _adressController.dispose();
    super.dispose();
  }

  // This function is triggered when the "Save" button is pressed
  void _saveForm() {
    final bool isValid = _formKey.currentState!.validate();
  }

  void _controllErrorValue() {
    setState(() {
      _firstNameController.text.isEmpty ? 'Fist Name is required' : null;
      _secondNameController.text.isEmpty ? 'Second Name is required' : null;
      _emailController.text.isEmpty ? 'Email is required' : null;
      _phoneController.text.isEmpty ? 'Phone is required' : null;
      _adressController.text.isEmpty ? 'Address is required' : null;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // brightness: Brightness.dark,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        toolbarHeight: 90,
        title: Text(
          'Reset Password ',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w200,
              fontSize: 18.sp),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            color: Colors.orange[700],
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
        ),
      ),
      body: Column(children: [
        Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.all(10.w),
            child: Column(
              children: [
                SizedBox(
                  height: 15.h,
                ),
                SizedBox(
                  width: 334.w,
                  height: 45.h,
                  child: TextFormFieldCustom(
                    'old password',
                    _emailController,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                SizedBox(
                  width: 334.w,
                  height: 45.h,
                  child: TextFormFieldCustom(
                    'New password',
                    _phoneController,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                SizedBox(
                  width: 334.w,
                  height: 45.h,
                  child: TextFormFieldCustom(
                    'confirm password',
                    _adressController,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 15.h,
        ),
        Padding(
          padding: EdgeInsets.all(15.w),
          child: SizedBox(
            height: 45.h,
            child: CustomButton(
              onpressed: () {
                Navigator.pushNamed(context, '/profile_screen');
              },
              backgroundColor: const Color(0xffFF7A18),
              childWidget: Text(
                'Change password',
                style: GoogleFonts.cairo(
                  color: const Color(0xffFFFFFF),
                  fontSize: 15.sp,
                ),
              ),
              width: 335.w,
              height: 75.h,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9.0),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

TextFormField TextFormFieldCustom(
    String hint, TextEditingController controller) {
  return TextFormField(
    controller: controller,
    keyboardType: TextInputType.visiblePassword,
    obscureText: true,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.white,
      hintText: hint,
      hintStyle: GoogleFonts.cairo(
        color: Color.fromARGB(255, 164, 168, 176),
        fontSize: 15.sp,
      ),
      // errorText: errorValue,
      errorStyle: GoogleFonts.cairo(
        color: Colors.black,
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
  );
}
