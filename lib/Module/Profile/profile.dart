import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loca_key_app/Widgets/custom_appbar.dart';

import '../../Widgets/custom_button.dart';
import '../../Widgets/profile_custom_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: CustomAppBar('Profile'),
        body: Padding(
          padding: EdgeInsetsDirectional.only(
              top: 16.h, bottom: 15.h, start: 20.w, end: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: 335.w,
                  height: 210.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.5.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/profilePic.png',
                          fit: BoxFit.fill,
                          width: 95.73.w,
                          height: 95.73.h,
                        ),
                        Text(
                          'Salsabeel B Alhams',
                          style: GoogleFonts.cairo(
                            color: const Color(0xff140606),
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'salshams23@gmail.com',
                          style: GoogleFonts.cairo(
                            color: const Color(0xffA5A5A5),
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                ProfileCustomItem(
                  text: 'Profile information',
                  onpressed: () {
                    Navigator.pushNamed(context, '/profile_info');
                  },
                ),
                SizedBox(
                  height: 10.h,
                ),
                ProfileCustomItem(
                  text: 'Password Reset',
                  onpressed: () {
                    Navigator.pushNamed(context, '/reset_password');
                  },
                ),
                SizedBox(
                  height: 10.h,
                ),
                ProfileCustomItem(
                  text: 'FAQ',
                  onpressed: () {},
                ),
                SizedBox(
                  height: 10.h,
                ),
                ProfileCustomItem(
                  text: 'About us',
                  onpressed: () =>
                      Navigator.pushNamed(context, '/about_us_screen'),
                ),
                SizedBox(
                  height: 10.h,
                ),
                ProfileCustomItem(
                  text: 'language',
                  onpressed: () =>
                      Navigator.pushNamed(context, '/languages_screen'),
                ),
                SizedBox(
                  height: 10.h,
                ),
                ProfileCustomItem(
                  text: 'Contact us',
                  onpressed: () =>
                      Navigator.pushNamed(context, '/contact_us_screen'),
                ),
                SizedBox(
                  height: 10.h,
                ),
                ProfileCustomItem(
                  text: 'Privacy Policy',
                  onpressed: () {},
                ),
                SizedBox(
                  height: 10.h,
                ),
                ProfileCustomItem(
                  text: 'Log out',
                  onpressed: () => showDialog(
                    context: context,
                    builder: (BuildContext context) => SizedBox(
                      width: 335.w,
                      height: 129.h,
                      child: AlertDialog(
                        title: const Text(
                          'Do you want to confirm logout?',
                          textAlign: TextAlign.center,
                        ),
                        titleTextStyle: GoogleFonts.cairo(
                          color: const Color(0xffF57A38),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        actions: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CustomButton(
                                backgroundColor: const Color(0xffF57A38),
                                childWidget: Text(
                                  'log out',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.cairo(
                                    color: const Color(0xffFFFFFF),
                                    fontSize: 15.sp,
                                  ),
                                ),
                                height: 41.h,
                                width: 100.w,
                                onpressed: () {
                                  Navigator.pushNamed(
                                      context, '/sign_in_screen');
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              SizedBox(
                                width: 7.w,
                              ),
                              CustomButton(
                                backgroundColor: const Color(0xffE7E8EB),
                                childWidget: Text(
                                  'Cancel',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.cairo(
                                    color: const Color(0xffFFFFFF),
                                    fontSize: 15.sp,
                                  ),
                                ),
                                height: 41.h,
                                width: 100.w,
                                onpressed: () {
                                  Navigator.of(context).pop();
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ],
                          ),
                        ],
                        actionsAlignment: MainAxisAlignment.start,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
