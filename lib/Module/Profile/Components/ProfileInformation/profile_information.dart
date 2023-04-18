import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';

class ProfileInformation extends StatefulWidget {
  const ProfileInformation({Key? key}) : super(key: key);

  @override
  State<ProfileInformation> createState() => _ProfileInformationState();
}

class _ProfileInformationState extends State<ProfileInformation> {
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
                      child: dataCard('Salsabeel'),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      width: 163.w,
                      height: 45.h,
                      child: dataCard('Alhams'),
                    ),
                  ]),
                  SizedBox(
                    height: 15.h,
                  ),
                  dataCard('salshams23@gmail.com'),
                  SizedBox(
                    height: 15.h,
                  ),
                  dataCard('+972567213894'),
                  SizedBox(
                    height: 15.h,
                  ),
                  dataCard('Gaza'),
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
                  Navigator.pushNamed(context, '/profile_edit');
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

  SizedBox dataCard(String text) {
    return SizedBox(
      width: 334.w,
      height: 45.h,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(5),
        height: 40.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
              color: const Color(0xffB1B5BD),
              fontSize: 15.sp,
              fontWeight: FontWeight.w300,
              fontFamily: 'Cairo'),
        ),
      ),
    );
  }
}
