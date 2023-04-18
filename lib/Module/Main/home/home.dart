import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loca_key_app/Widgets/on_boarding_content_home.dart';
import 'package:loca_key_app/Widgets/type.dart';

import '../../../Widgets/custom_appbar.dart';
import '../../../Widgets/custom_button.dart';
import '../../../Widgets/latest_offers_card.dart';
import '../../../Widgets/on_boarding_content_custom.dart';
import '../../../Widgets/page_view_indicator.dart';
import '../../../Widgets/page_view_indicator_Home.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  int pageIndex = 0;

  late PageController _pageController;
  int _currentPage = 0;
  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge,
        overlays: [SystemUiOverlay.bottom]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ));
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: CustomAppBar("Home"),
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                height: 80,
                width: 380.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 280.w,
                      height: 100.h,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.w),
                          color: Colors.white,
                        ),
                        child: const TextField(
                            textAlign: TextAlign.start,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              prefixIcon: const Icon(
                                Icons.search,
                                color: Color(0xff9F9F9F),
                              ),
                              fillColor: Colors.amber,
                              border: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(
                                  const Radius.circular(12.0),
                                ),
                                borderSide: BorderSide(
                                  width: 0,
                                  style: BorderStyle.solid,
                                ),
                              ),
                            )),
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      width: 40.w,
                      height: 40.h,
                      child: Image.asset(
                        'assets/images/Slider.png',
                        // fit: BoxFit.scaleDown,
                        width: 10.w,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Container(
                  padding: EdgeInsets.all(10.w),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Container(
                        width: 350.w,
                        height: 140.h,
                        child: PageView(
                          scrollDirection: Axis.horizontal,
                          controller: _pageController,
                          physics: BouncingScrollPhysics(),
                          onPageChanged: (int currentPage) {
                            setState(() => _currentPage = currentPage);
                          },
                          children: const [
                            OnBoardingContentHome(
                              image: 'powerpoint',
                            ),
                            OnBoardingContentHome(
                              image: 'outlock',
                            ),
                            OnBoardingContentHome(
                              image: 'powerpoint',
                            ),
                            OnBoardingContentHome(
                              image: 'outlock',
                            ),
                            OnBoardingContentHome(
                              image: 'powerpoint',
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Visibility(
                            visible: _currentPage < 5,
                            maintainSize: true,
                            maintainState: true,
                            maintainAnimation: true,
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: PageViewIndicatorCustomHome(
                                    isCurrentPage: _currentPage == 0,
                                    // marginEnd: 1.w,
                                  ),
                                ),
                                PageViewIndicatorCustomHome(
                                  isCurrentPage: _currentPage == 1,
                                  // marginEnd: 1.w,
                                ),
                                PageViewIndicatorCustomHome(
                                  // marginEnd: 1.w,
                                  isCurrentPage: _currentPage == 2,
                                ),
                                PageViewIndicatorCustomHome(
                                  // marginEnd: 1.w,
                                  isCurrentPage: _currentPage == 3,
                                ),
                                PageViewIndicatorCustomHome(
                                  // marginEnd: 1.w,
                                  isCurrentPage: _currentPage == 4,
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 15.w, top: 12.h),
                child: Text('Latest Offers',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.sp,
                      fontFamily: 'DINNextLTArabic',
                    )),
              ),
              Padding(
                padding: EdgeInsets.only(left: 15.w, top: 5.h),
                child: Text('Enjoy great offers for our best products',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 11.sp,
                      fontFamily: 'DINNextLTArabic',
                    )),
              ),
              Padding(
                padding: EdgeInsets.only(left: 15.w, top: 5.h),
                child: SizedBox(
                  height: 335.0,
                  child: ListView.builder(
                    physics: ClampingScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (BuildContext context, int index) =>
                        latestOffersCard(
                            'assets/images/powerpoint.png',
                            'Microsoft PowerPoint',
                            'Get it now with a Microsoft 365 subscription.',
                            '355',
                            'assets/images/cardtile.png',
                            '460\$'),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 15.w, top: 12.h),
                child: Text('Most Popular',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.sp,
                      fontFamily: 'DINNextLTArabic',
                    )),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 5.w, horizontal: 15.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Enjoy great offers for our best products',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 11.sp,
                          fontFamily: 'DINNextLTArabic',
                        )),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/home_category_screen');
                      },
                      child: Text('see all',
                          style: TextStyle(
                            color: Colors.orange,
                            fontSize: 11.sp,
                            fontFamily: 'DINNextLTArabic',
                          )),
                    ),
                  ],
                ),
              ),
              typeWidget(),
              Padding(
                padding: EdgeInsets.only(left: 15.w, top: 5.h),
                child: SizedBox(
                  height: 700.0,
                  child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 300,
                              childAspectRatio: 2 / 3,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10),
                      itemCount: 4,
                      itemBuilder: (BuildContext ctx, index) {
                        return latestOffersCard(
                            'assets/images/powerpoint.png',
                            'Microsoft PowerPoint',
                            'Get it now with a Microsoft 365 subscription.',
                            '355',
                            '',
                            '');
                      }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
