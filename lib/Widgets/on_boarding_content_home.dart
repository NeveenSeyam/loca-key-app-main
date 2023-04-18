import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'custom_button.dart';

class OnBoardingContentHome extends StatelessWidget {
  final String image;
  const OnBoardingContentHome({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 230,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.w),
                          child: const Text(
                            'PowerPoint',
                            style: TextStyle(
                              fontSize: 21,
                              fontFamily: 'DINNextLTArabic',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 6.h,
                        ),
                        Container(
                          padding: EdgeInsets.only(left: 10.w),
                          child: Text(
                            'Lorem ipsum dolor sit amet, consecteturadipiscing elit,\n sed do eiusmod tempor incididunt ut labore et dolore magna\n aliqua. Ut enim ad minim veniam',
                            maxLines: 3,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontFamily: 'DINNextLTArabic',
                              color: const Color(0xff042D4D),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          width: 120.w,
                          height: 29.h,
                          child: CustomButton(
                            onpressed: () {
                              Navigator.pushNamed(
                                  context, '/forget_password_screen4');
                            },
                            backgroundColor: const Color(0xffF57A38),
                            childWidget: Text(
                              'see more',
                              style: GoogleFonts.cairo(
                                color: const Color(0xffFFFFFF),
                                fontSize: 11.sp,
                              ),
                            ),
                            width: 135.w,
                            height: 15.h,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 20.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      'assets/images/$image.png',
                      alignment: Alignment.center,
                      fit: BoxFit.fill,
                      width: 150,
                      height: 150,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
