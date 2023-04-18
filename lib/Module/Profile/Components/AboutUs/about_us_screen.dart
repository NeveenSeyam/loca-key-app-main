import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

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
          'About us',
          style: GoogleFonts.cairo(
            color: const Color(0xff140606),
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(top: 24.h, start: 15.w, end: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'ABOUT US',
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Loca key \' nt stock company engaged in the sale and maintenance of all types of desktop computers, laptops and related accessories company is also working in the field of maintenance contracts with institutions, companies and extended networks and provide all the supplies for the targeted sectors in the field of technology.The company specializes in laptop maintenance and supply of spare parts for them.The company has a special section for the provision of all the organs of retail shops and businesses of (Barcode – thermal printers – displays the price – cash fund, etc.)',
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Target',
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Audiences governmental institutions, public institutions and companies, institutions and private companies, individuals, we are working on maintenance contracts to multi-task as there are multiple sections serve different areas.',
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Our Work Culture Company’s',
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Like Steve Jobs quotes, “Design is not just what it looks like and feels like. Design is how it works”. We always try to make a great output by this culture',
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset('assets/images/Icon.png'),
                  Padding(
                    padding: EdgeInsets.only(left: 13.8.w, right: 67.5.w),
                    child: Text(
                      'Fast Delivery',
                      style: GoogleFonts.cairo(
                        color: const Color(0xff140606),
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                  Image.asset('assets/images/Icon.png'),
                  Padding(
                    padding: EdgeInsets.only(left: 13.8.w),
                    child: Text(
                      'Communication is the Key',
                      style: GoogleFonts.cairo(
                        color: const Color(0xff140606),
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 11.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset('assets/images/Icon.png'),
                  Padding(
                    padding: EdgeInsets.only(left: 13.8.w, right: 12.5.w),
                    child: Text(
                      'Hungry for Explorations',
                      style: GoogleFonts.cairo(
                        color: const Color(0xff140606),
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                  Image.asset('assets/images/Icon.png'),
                  Padding(
                    padding: EdgeInsets.only(left: 13.8.w, right: 22.5.w),
                    child: Text(
                      'Weekly Evaluation ',
                      style: GoogleFonts.cairo(
                        color: const Color(0xff140606),
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 11.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset('assets/images/Icon.png'),
                  Padding(
                    padding: EdgeInsets.only(left: 13.8.w, right: 41.w),
                    child: Text(
                      'Teamwork Always',
                      style: GoogleFonts.cairo(
                        color: const Color(0xff140606),
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                  Image.asset('assets/images/Icon.png'),
                  Padding(
                    padding: EdgeInsets.only(left: 13.8.w),
                    child: Text(
                      'Update for the Trend',
                      style: GoogleFonts.cairo(
                        color: const Color(0xff140606),
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 11.h,
              ),
              Text(
                'Our Partners',
                style: GoogleFonts.cairo(
                  color: const Color(0xff140606),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              Container(
                child: Image.asset(
                  'assets/images/partener.png',
                  width: double.infinity,
                  height: 51.99.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(
                height: 54.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
