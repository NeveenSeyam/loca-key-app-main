import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String language = 'English';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        // brightness: Brightness.dark,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        toolbarHeight: 90,
        title: Text(
          'Profile Information',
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
      body: Container(
        // height: 400.h,
        padding: EdgeInsetsDirectional.only(top: 18.h, start: 20.w, end: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/profilePic.png',
              height: 95.h,
              width: 95.w,
              fit: BoxFit.fill,
            ),
            SizedBox(
              height: 15.h,
            ),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    Container(
                      width: 160.w,
                      height: 45.h,
                      child: TextFormFieldCustom(
                          'Salsabeel', _firstNameController),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      width: 163.w,
                      height: 45.h,
                      child:
                          TextFormFieldCustom('Alhams', _secondNameController),
                    ),
                  ]),
                  SizedBox(
                    height: 15.h,
                  ),
                  SizedBox(
                    width: 334.w,
                    height: 45.h,
                    child: TextFormFieldCustom(
                        'salshams23@gmail.com', _emailController),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  SizedBox(
                    width: 334.w,
                    height: 45.h,
                    child:
                        TextFormFieldCustom('+972567213894', _phoneController),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  SizedBox(
                    width: 334.w,
                    height: 45.h,
                    child: TextFormFieldCustom('Gaza', _adressController),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
            SizedBox(
              height: 45.h,
              child: CustomButton(
                onpressed: () {
                  Navigator.pushNamed(context, '/profile_screen');
                },
                backgroundColor: const Color(0xffFF7A18),
                childWidget: Text(
                  'Edit account',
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
          ],
        ),
      ),
    );
  }

  TextFormField TextFormFieldCustom(
      String hint, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hint,
        hintStyle: GoogleFonts.cairo(
          color: Color.fromARGB(255, 164, 168, 176),
          fontSize: 15.sp,
        ),
        errorText: _firstNameErrorValu,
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
}
