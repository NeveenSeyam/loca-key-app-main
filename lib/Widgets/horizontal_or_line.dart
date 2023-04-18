import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class HorizontalOrLine extends StatelessWidget {
  const HorizontalOrLine({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {

    return Row(children: [
      Expanded(
        child:  Container(
            margin:  EdgeInsets.only(left: 31.w, right:20.w),
            child: const Divider(
              color:  Color(0xffC7C7C7),
              thickness: 1,
            
            )),
      ),

      Text(
        label,
        style:GoogleFonts.cairo(
                color: const Color(0xffB1B5BD),
                fontSize: 16.sp,
                
              ),
        ),

      Expanded(
        child:  Container(
            margin:  EdgeInsets.only(left:20.w , right: 31.w),
            child: const Divider(
              color: Color(0xffC7C7C7),
              thickness: 1,
            )),
      ),
    ]);
  }
}