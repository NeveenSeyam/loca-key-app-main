import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Widgets/latest_offers_card.dart';

enum BestTutorSite { Arabic, English, Frinch }

class LanguagesScreen extends StatefulWidget {
  const LanguagesScreen({Key? key}) : super(key: key);

  @override
  State<LanguagesScreen> createState() => _LanguagesScreenState();
}

class _LanguagesScreenState extends State<LanguagesScreen> {
  BestTutorSite _site = BestTutorSite.Arabic;

  String language = 'Arabic';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          // brightness: Brightness.dark,
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          toolbarHeight: 90,
          title: Text(
            'Language',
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
        body: Column(
          children: [
            languageCard('Arabic'),
            languageCard('English'),
            languageCard('Frinch'),
          ],
        ));
  }

  Container languageCard(
    String lang,
  ) {
    return Container(
      height: 70.h,
      padding: EdgeInsets.symmetric(vertical: 3.w, horizontal: 10.w),
      child: GestureDetector(
        onTap: () {},
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 14.w,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  lang,
                  style: const TextStyle(color: Colors.black),
                ),
                Radio(
                  activeColor: Colors.orange,
                  value: lang == 'Arabic'
                      ? BestTutorSite.Arabic
                      : lang == 'English'
                          ? BestTutorSite.English
                          : BestTutorSite.Frinch,
                  groupValue: _site,
                  onChanged: (value) {
                    setState(() {
                      _site = value!;
                    });
                  },
                ),
              ],
            ),
            // Text(
            //   " Arabic",
            //   style: GoogleFonts.cairo(
            //     color: const Color(0xff140606),
            //     fontSize: 15.sp,
            //     fontWeight: FontWeight.w600,
            //   ),
            // ),
          ),
        ),
      ),
    );
  }
}
