import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loca_key_app/Widgets/custom_appbar.dart';

import '../../../Widgets/latest_offers_card.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F7F8),
      appBar: AppBar(
        // brightness: Brightness.dark,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        toolbarHeight: 90,
        title: Text(
          'Category',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w200,
              fontSize: 18.sp),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            color: Colors.orange[700],
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
        ),
      ),
      body: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 10.w),
              width: 82.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  pageIndex == 0
                      ? Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.w),
                            color: Colors.grey[400],
                          ),
                          margin: EdgeInsets.all(5.w),
                          padding: EdgeInsets.all(10.w),
                          child: Column(
                            children: [
                              IconButton(
                                  enableFeedback: false,
                                  onPressed: () {
                                    setState(() {
                                      pageIndex = 0;
                                    });
                                  },
                                  icon: Image.asset(
                                    'assets/images/Microsoft.png',
                                    fit: BoxFit.fill,
                                    width: 80.w,
                                    height: 60.h,
                                    // color: Colors.white,
                                    matchTextDirection: true,
                                  )),
                              Text(
                                'Home',
                                style: TextStyle(
                                    fontSize: 10.sp,
                                    color: pageIndex == 0
                                        ? Colors.white
                                        : Colors.black),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            IconButton(
                                enableFeedback: false,
                                onPressed: () {
                                  setState(() {
                                    pageIndex = 0;
                                  });
                                },
                                icon: Image.asset(
                                  'assets/images/Microsoft.png',
                                  fit: BoxFit.fill,
                                  width: 80.w,
                                  height: 60.h,
                                  matchTextDirection: true,
                                )),
                            Text(
                              'Home',
                              style: TextStyle(
                                  fontSize: 10.sp, color: Colors.black),
                            ),
                          ],
                        ),
                  SizedBox(
                    height: 10.h,
                  ),
                  pageIndex == 1
                      ? Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.w),
                            color: Colors.grey[400],
                          ),
                          margin: EdgeInsets.all(5.w),
                          padding: EdgeInsets.all(10.w),
                          child: Column(
                            children: [
                              IconButton(
                                  enableFeedback: false,
                                  onPressed: () {
                                    setState(() {
                                      pageIndex = 1;
                                    });
                                  },
                                  icon: Image.asset(
                                    'assets/images/adobe.png',
                                    fit: BoxFit.fill,
                                    width: 80.w,
                                    height: 60.h,
                                    // color: Colors.white,
                                    matchTextDirection: true,
                                  )),
                              Text(
                                'Home',
                                style: TextStyle(
                                    fontSize: 10.sp,
                                    color: pageIndex == 1
                                        ? Colors.white
                                        : Colors.black),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            IconButton(
                                enableFeedback: false,
                                onPressed: () {
                                  setState(() {
                                    pageIndex = 1;
                                  });
                                },
                                icon: Image.asset(
                                  'assets/images/adobe.png',
                                  fit: BoxFit.fill,
                                  width: 80.w,
                                  height: 60.h,
                                  matchTextDirection: true,
                                )),
                            Text(
                              'Home',
                              style: TextStyle(
                                  fontSize: 10.sp, color: Colors.black),
                            ),
                          ],
                        ),
                  SizedBox(
                    height: 10.h,
                  ),
                  pageIndex == 2
                      ? Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.w),
                            color: Colors.grey[400],
                          ),
                          margin: EdgeInsets.all(5.w),
                          padding: EdgeInsets.all(10.w),
                          child: Column(
                            children: [
                              IconButton(
                                  enableFeedback: false,
                                  onPressed: () {
                                    setState(() {
                                      pageIndex = 2;
                                    });
                                  },
                                  icon: Image.asset(
                                    'assets/images/widows.png',
                                    fit: BoxFit.fill,
                                    width: 80.w,
                                    height: 60.h,
                                    // color: Colors.white,
                                    matchTextDirection: true,
                                  )),
                              Text(
                                'Home',
                                style: TextStyle(
                                    fontSize: 10.sp,
                                    color: pageIndex == 2
                                        ? Colors.white
                                        : Colors.black),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            IconButton(
                                enableFeedback: false,
                                onPressed: () {
                                  setState(() {
                                    pageIndex = 2;
                                  });
                                },
                                icon: Image.asset(
                                  'assets/images/widows.png',
                                  fit: BoxFit.fill,
                                  width: 80.w,
                                  height: 60.h,
                                  matchTextDirection: true,
                                )),
                            Text(
                              'Home',
                              style: TextStyle(
                                  fontSize: 10.sp,
                                  color: pageIndex == 1
                                      ? Colors.white
                                      : Colors.black),
                            ),
                          ],
                        ),
                  SizedBox(
                    height: 10.h,
                  ),
                  pageIndex == 3
                      ? Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.w),
                            color: Colors.grey[400],
                          ),
                          margin: EdgeInsets.all(5.w),
                          padding: EdgeInsets.all(10.w),
                          child: Column(
                            children: [
                              IconButton(
                                  enableFeedback: false,
                                  onPressed: () {
                                    setState(() {
                                      pageIndex = 3;
                                    });
                                  },
                                  icon: Image.asset(
                                    'assets/images/kaspersky.png',
                                    fit: BoxFit.fill,
                                    width: 80.w,
                                    height: 60.h,
                                    // color: Colors.white,
                                    matchTextDirection: true,
                                  )),
                              Text(
                                'Home',
                                style: TextStyle(
                                    fontSize: 10.sp,
                                    color: pageIndex == 3
                                        ? Colors.white
                                        : Colors.black),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            IconButton(
                                enableFeedback: false,
                                onPressed: () {
                                  setState(() {
                                    pageIndex = 3;
                                  });
                                },
                                icon: Image.asset(
                                  'assets/images/kaspersky.png',
                                  fit: BoxFit.fill,
                                  width: 80.w,
                                  height: 60.h,
                                  matchTextDirection: true,
                                )),
                            Text(
                              'Home',
                              style: TextStyle(
                                  fontSize: 10.sp, color: Colors.black),
                            ),
                          ],
                        ),
                ],
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 700.0,
                child: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 200,
                              childAspectRatio: 1 / 1.5,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10),
                      itemCount: 4,
                      itemBuilder: (BuildContext ctx, index) {
                        return latestOffersCard('assets/images/powerpoint.png',
                            'Microsoft PowerPoint', '', '355', '', '');
                      }),
                ),
              ),
            ),
          ]),
    );
  }
}
